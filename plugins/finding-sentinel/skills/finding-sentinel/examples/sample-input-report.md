# Security Threat Model Report

| Field | Value |
|-------|-------|
| **Report ID** | `threat-model-2026-03-20` |
| **Repository** | `acme-api` |
| **Report Date** | 2026-03-20 |
| **Producing Skill** | `openai-security-threat-model` |
| **Scope** | Full repository scan — all Go source files under `src/` |
| **Model** | `o3` |
| **Total Findings** | 6 |
| **Critical** | 1 |
| **High** | 2 |
| **Medium** | 2 |
| **Low** | 1 |

---

## Scope

This report covers the `acme-api` Go web application, a RESTful backend service providing user management, payments, and profile functionality. The analysis targeted the full `src/` directory tree and focused on data handling, authentication, and inter-service communication boundaries.

**Included:**
- HTTP handlers (`src/handlers/`)
- Business logic services (`src/services/`)
- Middleware (`src/middleware/`)
- Authentication (`src/auth/`)
- API import/export endpoints (`src/api/`)

**Excluded:**
- Infrastructure-as-code (`terraform/`)
- Frontend assets
- Third-party vendor code

---

## Trust Boundaries

### TB-1: Public Internet → API Gateway
All unauthenticated HTTP traffic enters through `src/middleware/`. Requests are expected to be treated as untrusted until validated by the auth layer.

### TB-2: API Gateway → Internal Services
Authenticated requests are forwarded to internal service handlers. At this boundary, user-supplied data should be fully validated before reaching business logic.

### TB-3: Internal Services → Database
Service layer communicates with PostgreSQL. SQL queries constructed at this boundary must use parameterized statements to prevent injection.

### TB-4: Internal Services → External Payment Provider
The payment service communicates with a third-party refund API over mTLS. Concurrency controls must be enforced before external calls are made.

---

## Threats and Findings

### THREAT-01 — [Critical] SQL Injection in User Search

**File:** `src/handlers/user_handler.go:89`
**Function:** `SearchUsers()`

**Description:**
The `SearchUsers` handler constructs a SQL query by directly concatenating the `q` query parameter into the query string without sanitization or parameterization. An attacker who controls the `q` parameter can inject arbitrary SQL, enabling data exfiltration, modification, or deletion.

**Code Snippet:**
```go
// src/handlers/user_handler.go:87
func SearchUsers(db *sql.DB, w http.ResponseWriter, r *http.Request) {
    query := r.URL.Query().Get("q")
    rows, err := db.Query("SELECT id, name, email FROM users WHERE name LIKE '%" + query + "%'")
    // ...
}
```

**Impact:**
An unauthenticated attacker can enumerate all users, extract password hashes, or drop tables. This represents full database compromise.

**Recommendation:**
Replace string concatenation with a parameterized query:
```go
rows, err := db.Query("SELECT id, name, email FROM users WHERE name LIKE $1", "%"+query+"%")
```

---

### THREAT-02 — [High] Stored XSS via Profile Bio Field

**File:** `src/handlers/profile_handler.go:142`
**Function:** `UpdateProfile()`

**Description:**
The `UpdateProfile` handler stores a user-supplied `bio` field directly in the database and the value is later rendered into HTML responses without HTML escaping. An attacker can inject a malicious `<script>` payload into their bio, which executes in the browsers of any user who views the profile.

**Code Snippet:**
```go
// src/handlers/profile_handler.go:140
func UpdateProfile(db *sql.DB, w http.ResponseWriter, r *http.Request) {
    bio := r.FormValue("bio")
    // bio is stored as-is and later rendered directly into HTML template:
    // <div class="bio">{{.Bio}}</div>  ← unescaped template action
    _, err := db.Exec("UPDATE profiles SET bio = $1 WHERE user_id = $2", bio, userID)
    // ...
}
```

**Impact:**
Stored XSS allows session hijacking, credential theft, and defacement. Any admin who views the malicious profile is at elevated risk of account takeover.

**Recommendation:**
Use `html/template` (not `text/template`) for all HTML rendering. Validate and strip disallowed HTML tags at write time using a library such as `bluemonday`.

---

### THREAT-03 — [Medium] Race Condition in Payment Refund Processing

**File:** `src/services/payment_service.go:67`
**Function:** `ProcessRefund()`

**Description:**
The `ProcessRefund` function reads the order's refund status, checks whether a refund has already been issued, and then issues the refund — all without holding a lock. Under concurrent load, two goroutines can both read a `refund_issued = false` state and each independently proceed to issue a refund, resulting in a duplicate payment to the customer.

**Code Snippet:**
```go
// src/services/payment_service.go:65
func ProcessRefund(db *sql.DB, orderID string) error {
    order, _ := getOrder(db, orderID)
    if order.RefundIssued {
        return ErrAlreadyRefunded
    }
    // No lock held — another goroutine can pass this check simultaneously
    if err := externalRefundAPI.Issue(orderID); err != nil {
        return err
    }
    return markRefundIssued(db, orderID)
}
```

**Impact:**
Double-refund payouts cause direct financial loss. Severity scales with the value of affected orders and request volume.

**Recommendation:**
Use a database-level advisory lock or a `SELECT ... FOR UPDATE` on the order row to serialize concurrent refund requests for the same order ID.

---

### THREAT-04 — [Low] Verbose Stack Traces Exposed in Production Error Responses

**File:** `src/middleware/error_handler.go:23`
**Function:** `ErrorHandler()`

**Description:**
The global error handler middleware includes the full Go runtime stack trace in the HTTP response body when an unhandled error occurs. In production, this leaks internal file paths, function names, and library versions to any client that triggers an error condition.

**Code Snippet:**
```go
// src/middleware/error_handler.go:21
func ErrorHandler(next http.Handler) http.Handler {
    return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
        defer func() {
            if err := recover(); err != nil {
                trace := debug.Stack()
                http.Error(w, fmt.Sprintf("Internal error: %v\n%s", err, trace), 500)
            }
        }()
        next.ServeHTTP(w, r)
    })
}
```

**Impact:**
Leaked stack traces assist attackers in mapping the application's internal structure, identifying vulnerable library versions, and crafting more targeted exploits. Severity is Low in isolation but elevates the impact of other vulnerabilities.

**Recommendation:**
Log the full stack trace server-side (to a structured logger or SIEM) and return only a generic error message and a correlation ID to the client. Never include `debug.Stack()` output in HTTP responses.

---

### THREAT-05 — [Medium] Insecure Deserialization in Data Import Endpoint

**File:** `src/api/import_handler.go:55`
**Function:** `ImportData()`

> **Note for validation tooling:** This file path is stale. The handler was moved to `src/handlers/import_handler.go` during a package restructure. This finding is included to demonstrate Phase 1 stale-reference correction.

**Description:**
The `ImportData` endpoint accepts a JSON payload and deserializes it directly into an interface{} value using `encoding/gob` without schema validation. A crafted payload can exploit `gob`'s type registry to instantiate unexpected types, potentially triggering unintended code paths or panics.

**Code Snippet:**
```go
// src/api/import_handler.go:53  (stale path — see note above)
func ImportData(w http.ResponseWriter, r *http.Request) {
    var data interface{}
    dec := gob.NewDecoder(r.Body)
    if err := dec.Decode(&data); err != nil {
        http.Error(w, "decode error", 400)
        return
    }
    processImport(data)
}
```

**Impact:**
Insecure deserialization can lead to denial of service via malformed payloads or, in the worst case, arbitrary type instantiation. Combined with registered types that have side-effecting methods, this may escalate to remote code execution.

**Recommendation:**
Replace `gob` deserialization of arbitrary interface{} values with strongly typed structs and `encoding/json`. Validate all fields against an allowlist schema before processing.

---

### THREAT-06 — [High] Authentication Bypass via Legacy Login Path

**File:** `src/auth/legacy_login.go:34`
**Function:** `LegacyAuth()`

> **Note for validation tooling:** This file no longer exists. `legacy_login.go` was removed during the authentication refactor in a prior sprint. This finding should be marked NOT_FOUND in Phase 1 triage — it is a false positive referencing deleted code.

**Description:**
The `LegacyAuth` function in the legacy login handler performs authentication by comparing a user-supplied token against a hardcoded fallback secret, bypassing the primary JWT verification middleware. This was introduced as a temporary compatibility shim and was never removed.

**Code Snippet:**
```go
// src/auth/legacy_login.go:32  (file no longer exists)
func LegacyAuth(w http.ResponseWriter, r *http.Request) {
    token := r.Header.Get("X-Legacy-Token")
    if token == "supersecret-legacy-token" {
        // grants full admin session without credential verification
        grantAdminSession(w, r)
        return
    }
    http.Error(w, "unauthorized", 401)
}
```

**Impact:**
Anyone with knowledge of the hardcoded token can obtain an admin session without valid credentials, resulting in full account takeover and privilege escalation.

**Recommendation:**
Remove the legacy authentication path entirely. Ensure no hardcoded fallback secrets exist anywhere in the codebase. Audit git history to confirm the token value was never committed to a public repository.

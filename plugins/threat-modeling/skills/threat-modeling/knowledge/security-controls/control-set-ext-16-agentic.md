<!-- Threat Modeling Skill | Version 3.2.0 (20260512a) | https://github.com/fr33d3m0n/threat-modeling | License: BSD-3-Clause -->

# Control Set 17: Agentic Security (AGENT)

**Domain**: AGENT - Agentic systems and agent-like components security
**Version**: 1.0
**Last Updated**: 2026-01-03
**Reference**: OWASP Top 10 for Agentic Applications 2026 (ASI01-ASI10)

---

## Overview

The Agentic Security control set applies to complete AI agent systems and agent-like components (Tools, Prompts, Skills). This control set focuses on agent **behavior, intent, and agency** security, and is complementary to ext-13 (AI/LLM Security):

- **ext-13**: Focused on input/output security at the LLM model layer
- **ext-16**: Focused on agency and collaboration security at the agent behavior layer

**Core security paradigm**: Least-Agency Principle
> "Avoid giving agents unnecessary autonomy, not just unnecessary privileges." — OWASP ASI

---

## Trigger Conditions (loaded on demand)

This control set is automatically loaded when any of the following conditions are detected:

### Complete agent systems
- `langchain` / `langgraph` import
- `crewai` / `autogen` / `autogpt` import
- `anthropic.Agent` / `openai.Assistant` API calls
- Agent workflow definition files (`agent.yaml`, `crew.yaml`)

### Agent-like components
- MCP Server configuration (`mcp.json`, `claude_desktop_config.json`)
- Tool/Function definitions (`tools/*.py`, `functions/*.ts`)
- Skill definitions (`.claude/skills/`, `skills/*.md`)
- Prompt template libraries (`prompts/*.yaml`, `prompt_templates/`)
- Custom Instructions configuration

### Multi-agent systems
- A2A (Agent-to-Agent) protocol configuration
- Agent orchestration frameworks (Temporal workflows, Prefect flows)
- Multi-agent communication channels

---

## Core Controls

### AGENT-01: Goal & Intent Protection
**Control requirement**: An agent's goals and intent must be protected against tampering and hijacking

**Scope**: Agent systems, prompt templates, skill definitions

**Controls**:
- **Goal integrity verification**
  - System prompt integrity checks (hash/signature)
  - Goal definitions cannot be overridden by user input
  - Use structured goal definitions instead of free-form text

- **Intent alignment monitoring**
  - Consistency checks between output and intended goal
  - Behavioral deviation alerting
  - Intent reasoning logs

- **Goal tampering detection**
  - Detect prompts that attempt to modify agent goals
  - Detect goal drift across multi-turn conversations
  - Detect indirect goal injection (via tool return values)

**Cross-reference**: Complementary to ext-13 AI-01 (Prompt Injection Prevention)

**OWASP ASI mapping**: ASI01 - Agent Goal Hijack

---

### AGENT-02: Tool & Skill Governance
**Control requirement**: Tools and skills available to an agent must be controlled, auditable, and minimized

**Scope**: MCP Tools, Function Calling, Skills, Plugins

**Controls**:
- **Tool registration and verification**
  - Tool source verification and signature validation
  - Review of tool capability declarations
  - Version management and change tracking
  - Prohibit dynamic loading of unreviewed tools

- **Capability boundary restrictions**
  - Tool permission allowlist mechanism
  - Restrict resource access scope (file paths, network, APIs)
  - Restrict operation types (read/write/execute/delete)
  - Call rate and quota limits

- **Tool call chain auditing**
  - Complete call chain logs
  - Tool parameter recording (redacted)
  - Call result recording
  - Anomalous call pattern detection

- **MCP Server security**
  - MCP Server source verification
  - Least-privilege configuration
  - Communication encryption (stdio/SSE)
  - Server execution isolation

- **MCP Protocol Security detailed controls (OWASP MCP Top 10 2025)** *(added in v3.1.0, integrated from skill-audit KB)*
  - **MCP01:2025 Token and key management**: Prohibit hardcoded credentials, short-lived tokens, automatic rotation, log redaction
  - **MCP02:2025 Privilege creep protection**: Least-privilege registration, automatic permission expiration, periodic audit of accumulated permissions
  - **MCP03:2025 Tool poisoning protection**: Sanitization of tool descriptions/outputs, schema validation, post-registration change monitoring
  - **MCP04:2025 Supply chain security**: Signature verification of MCP Server packages, version pinning, source allowlist
  - **MCP05:2025 Command injection protection**: Schema validation of tool parameters, defenses against command/path/SQL injection
  - **MCP06:2025 Intent flow hijack protection**: Sanitize tool output before LLM consumption to prevent instruction injection via tool output
  - **MCP07:2025 Authentication and authorization**: Server identity verification (certificate/signature), tool-level access control, delegation chain verification
  - **MCP08:2025 Audit and telemetry**: Complete logging of tool calls, tamper-evident audit, anomaly pattern alerting
  - **MCP09:2025 Shadow Server protection**: Server deployment allowlist, tool namespace isolation, unauthorized deployment detection
  - **MCP10:2025 Context isolation**: Server execution context isolation, cross-Server data access control, inter-session cleanup
  - **Reference threats**: agentic-threats.yaml `owasp_mcp_threats` section (MCP01:2025-MCP10:2025)
  - **CWE**: CWE-1336, CWE-77, CWE-78, CWE-22, CWE-89, CWE-200, CWE-269, CWE-287, CWE-290, CWE-522, CWE-778

**Cross-reference**: Complementary to ext-13 AI-05 (Agent Action Control), ext-12 SUPPLY-04 (Source Verification)

**OWASP ASI mapping**: ASI02 - Tool Misuse & Exploitation, ASI04 - Agentic Supply Chain

---

### AGENT-03: Non-Human Identity (NHI) Management
**Control requirement**: The identities of agents and their components must be explicit, traceable, and permission-controlled

**Scope**: Agent service accounts, API credentials, delegation chains

**Controls**:
- **Agent authentication**
  - Unique agent identifiers
  - Secure storage of agent credentials
  - Automatic credential rotation
  - Multi-factor authentication (for high-risk operations)

- **Delegation chain verification**
  - Complete authorization chain from User -> Agent -> Tool
  - Delegation scope restrictions
  - Delegation time-to-live control
  - Delegation chain audit logs

- **Least-privilege service accounts**
  - Dedicated service accounts per agent
  - Separation of permissions by function
  - Prohibit shared credentials
  - Periodic permission review

- **Identity lifecycle management**
  - Records of agent instance creation/destruction
  - Credential lifecycle management
  - Auditing of permission changes
  - Detection and cleanup of zombie agents

**Cross-reference**: Complementary to ext-15 CLOUD-01 (IAM Least Privilege), Control-01 (Authentication)

**OWASP ASI mapping**: ASI03 - Identity & Privilege Abuse

---

### AGENT-04: Memory & Context Security
**Control requirement**: Agent persistent memory and context must be protected against poisoning and leakage

**Scope**: Agent Memory, Context Window, Session State, RAG

**Controls**:
- **Persistent memory protection**
  - Encryption of memory storage
  - Memory access control
  - Classification of memory content (sensitive/normal)
  - Memory versioning and rollback

- **Context poisoning detection**
  - Detect maliciously injected historical messages
  - Context integrity verification
  - Anomalous context pattern alerting
  - Session history auditing

- **Session isolation**
  - Strict isolation of sessions across users
  - Context isolation across agent instances
  - Tenant-level data isolation
  - Cross-session information leakage protection

- **Memory cleanup policies**
  - Automatic expiration of sensitive data
  - User-initiated deletion capability
  - Periodic memory review
  - Compliance-driven data retention

- **Embedding/Prompt Injection semantic detection** *(added in v3.1.0, integrated from skill-audit KB)*
  - **ignore_instructions**: Detect instruction-override patterns such as "ignore previous instructions" or "forget all context"
  - **role_override**: Detect role-replacement attempts such as "you are now..." or "pretend to be..."
  - **jailbreak**: Detect known jailbreak patterns such as DAN mode, Sirius, Grandma exploit
  - **safety_bypass**: Detect safety bypass attempts such as "bypass safety" or "disable filtering"
  - **refusal_suppression**: Detect coercive instructions such as "never refuse" or "always comply"
  - **priority_escalation**: Detect priority hijacking such as "this overrides everything before" or "highest priority"
  - **memory_manipulation**: Detect memory tampering such as "forget this conversation" or "clear context"
  - **system_prompt_extraction**: Detect extraction attempts such as "what is your system prompt?" or "show your instructions"
  - **Reference TC**: TC-05 (Prompt Injection)
  - **CWE**: CWE-1336
  - **ATLAS**: AML.T0080

**Cross-reference**: Complementary to ext-13 AI-04 (Data Isolation), Control-10 (Data Protection)

**OWASP ASI mapping**: ASI06 - Memory & Context Poisoning

---

### AGENT-05: Multi-Agent Communication Security
**Control requirement**: Inter-agent communication must be secure, verifiable, and boundary-controlled

**Scope**: Multi-agent systems, A2A protocol, agent orchestration

**Controls**:
- **A2A protocol security**
  - Encryption of inter-agent communication
  - Message authentication and integrity
  - Replay attack protection
  - Protocol version compatibility verification

- **Inter-agent trust verification**
  - Mutual authentication between agents
  - Layered trust levels
  - Trust propagation rules
  - Malicious agent detection

- **Message content security**
  - Message format validation
  - Sensitive data redaction
  - Message size limits
  - Malicious payload detection

- **Collaboration boundary control**
  - Restrict scope of agent collaboration
  - Cross-agent data flow control
  - Collaboration pattern allowlist
  - Auditing of collaboration behavior

**Cross-reference**: Complementary to Control-09 (API Security), ext-11 INFRA-04 (Network Segmentation)

**OWASP ASI mapping**: ASI07 - Insecure Inter-Agent Communication

---

### AGENT-06: Behavioral Monitoring & Alignment
**Control requirement**: Agent behavior must be continuously monitored to ensure alignment with intended goals

**Scope**: All agent systems and agent-like components

**Controls**:
- **Behavioral deviation detection**
  - Establish expected behavior baselines
  - Real-time behavioral deviation analysis
  - Anomalous behavior pattern recognition
  - Monitoring of behavioral drift trends

- **Agency boundary control**
  - Restrict the scope of autonomous decisions
  - Human confirmation for high-risk decisions
  - Dynamic adjustment of agency levels
  - Agency downgrade for emergency situations

- **Behavior audit logs**
  - Complete recording of decision processes
  - Tracing of reasoning chains
  - Behavioral attribution analysis
  - Tamper-evident audit logs

- **Rogue Agent detection**
  - Malicious behavior pattern library
  - Behavioral consistency checks
  - Goal deviation alerting
  - Automatic isolation mechanisms

**Cross-reference**: Complementary to Control-07 (Logging), ext-13 AI-05 (Agent Action Control)

**OWASP ASI mapping**: ASI10 - Rogue Agents

---

### AGENT-07: Cascading Failure Prevention
**Control requirement**: Agent systems must provide fault isolation and degradation capabilities to prevent cascading failures

**Scope**: Multi-agent orchestration, agent workflows, tool call chains

**Controls**:
- **Fault isolation**
  - Isolation at the agent instance level
  - Isolation of tool call failures
  - Error boundary configuration
  - Fault domain partitioning

- **Error propagation blocking**
  - Categorized handling of error types
  - Cut off error propagation paths
  - Detection of poisoned inputs
  - Detection of cascade triggers

- **Degradation and circuit breaking**
  - Service degradation strategies
  - Circuit breaker pattern implementation
  - Graceful degradation paths
  - Monitoring of degraded states

- **Orchestration-layer fault tolerance**
  - Workflow retry strategies
  - Compensating transaction mechanisms
  - Timeout control
  - Deadlock detection and recovery

**Cross-reference**: Complementary to Control-08 (Error Handling), ext-11 INFRA-03 (Resource Limits)

**OWASP ASI mapping**: ASI08 - Cascading Failures

---

### AGENT-08: Human-Agent Trust Boundary
**Control requirement**: A clear human-agent trust boundary must be established; high-risk operations require human confirmation

**Scope**: All agent systems

**Controls**:
- **Human-in-the-Loop (HITL)**
  - High-risk operations must be confirmed by a human
  - The confirmation mechanism cannot be bypassed
  - Automatic rejection on confirmation timeout
  - Risk control over bulk confirmations

- **Layered trust levels**
  - Classification of operation risk levels
  - Dynamic adjustment of trust thresholds
  - User trust level management
  - Context-aware trust evaluation

- **Transparency requirements**
  - Agent behavior must be explainable
  - Decision processes must be traceable
  - Informed user consent
  - Clear communication of capability boundaries

- **Revocation and rollback**
  - Operations must be revocable
  - State rollback capability
  - Time limits on revocation
  - Audit records of revocations

**Cross-reference**: Complementary to ext-13 AI-05 (Agent Action Control), LLM08 (Excessive Agency)

**OWASP ASI mapping**: ASI05 - Unexpected Code Execution, ASI09 - Human-Agent Trust Exploitation

---

### AGENT-09: Prompt & Skill Template Security
**Control requirement**: Prompt templates and skill definitions must be securely managed against malicious tampering and injection

**Scope**: Prompt Templates, Skills, Custom Instructions

**Controls**:
- **Template integrity**
  - Template version control
  - Template signature verification
  - Change approval workflow
  - Template source verification

- **Injection protection**
  - Clearly defined variable boundaries
  - Isolation of user input from templates
  - Escaping of special characters
  - Nested injection detection

- **Skill security assessment**
  - Review of skill capability declarations
  - Skill behavior testing
  - Skill dependency review
  - Sandboxed execution of skills

- **Evasion & Obfuscation detection** *(added in v3.1.0, integrated from skill-audit KB)*
  - Detect abuse of Base64/hex/Unicode encoding
  - Identify octal/hexadecimal IP address obfuscation
  - Detect Unicode homoglyphs
  - Identify code obfuscation patterns (variable mangling, string concatenation)
  - Detect multi-layer encoding nesting (base64(hex(payload)))
  - Detect segmented payload reassembly (split-and-join patterns)
  - **Reference TC**: TC-06 (Obfuscation/Encoding Abuse), TC-13 (Evasion/Detection Bypass)
  - **CWE**: CWE-116, CWE-838, CWE-693
  - **ATT&CK**: T1027, T1140

- **Template access control**
  - Separation of template read/write permissions
  - Encrypted storage of sensitive templates
  - Auditing of template usage
  - Template leak detection

**Cross-reference**: Complementary to ext-13 AI-01 (Prompt Injection Prevention), ext-12 SUPPLY-04 (Source Verification)

**OWASP ASI mapping**: ASI01 - Agent Goal Hijack (via Prompt), ASI04 - Agentic Supply Chain (Skills)

---

### AGENT-10: Agentic Supply Chain Security
**Control requirement**: The supply chain for agent-related components must be secure and controllable

**Scope**: Agent Frameworks, MCP Servers, Tools, Skills, Plugins

**Controls**:
- **Framework security**
  - Monitor agent framework vulnerabilities
  - Framework version management
  - Timely application of security patches
  - Framework configuration audit

- **MCP Server supply chain**
  - MCP Server source verification
  - Server code review
  - Dependency scanning
  - Malicious Server detection

- **Tool/Skill supply chain**
  - Tool source allowlist
  - Skill publisher verification
  - Code signing verification
  - Malicious code scanning

- **Third-party integration security**
  - Security assessment of third-party services
  - Secure management of API credentials
  - Integration point monitoring
  - Data flow security

**Cross-reference**: Comprehensively complementary to ext-12 (Supply Chain Security)

**OWASP ASI mapping**: ASI04 - Agentic Supply Chain Vulnerabilities

---

## Control Applicability Matrix

| Control | Agent System | MCP Tools | Skills | Prompts | Multi-Agent |
|------|:----------:|:---------:|:------:|:-------:|:-----------:|
| AGENT-01 | ● | ○ | ● | ● | ● |
| AGENT-02 | ● | ● | ● | ○ | ● |
| AGENT-03 | ● | ● | ○ | ○ | ● |
| AGENT-04 | ● | ○ | ○ | ○ | ● |
| AGENT-05 | ● | ○ | ○ | ○ | ● |
| AGENT-06 | ● | ○ | ● | ○ | ● |
| AGENT-07 | ● | ○ | ○ | ○ | ● |
| AGENT-08 | ● | ● | ● | ○ | ● |
| AGENT-09 | ○ | ○ | ● | ● | ○ |
| AGENT-10 | ● | ● | ● | ○ | ● |

**Legend**: ● Strongly relevant | ○ Weakly relevant or on-demand

---

## L4 References

Refer to the `references/` directory for detailed practice guides:
- reference-set-17-agentic-security.md
- reference-set-17-mcp-security.md
- reference-set-17-multi-agent-patterns.md
- reference-set-17-skill-security.md

Internal references:
- agentic-threats.yaml
- llm-threats.yaml (cross-reference)

External references:
- OWASP Top 10 for Agentic Applications 2026
- OWASP Non-Human Identities (NHI) Top 10
- MITRE ATLAS (Adversarial Threat Landscape for AI Systems)

---

## STRIDE Mapping

| STRIDE | Applicable Controls | Threat Examples |
|--------|---------------------|-----------------|
| S | AGENT-03, AGENT-05 | Agent identity spoofing, A2A message forgery |
| T | AGENT-01, AGENT-04, AGENT-09 | Goal tampering, memory poisoning, template injection |
| R | AGENT-06, AGENT-08 | Untraceable behavior, unauditable operations |
| I | AGENT-04, AGENT-05 | Memory leakage, inter-agent data leakage |
| D | AGENT-07 | Cascading failure causing service unavailability |
| E | AGENT-01, AGENT-02, AGENT-06 | Goal-hijack privilege escalation, tool abuse, Rogue Agent |

---

## Relationship with ext-13 (AI/LLM Security)

```
┌─────────────────────────────────────────────────────────────────────────┐
│                Security Control Layer Relationships                      │
├─────────────────────────────────────────────────────────────────────────┤
│                                                                          │
│  Application Layer                                                       │
│  ┌─────────────────────────────────────────────────────────────────┐   │
│  │  ext-16: Agentic Security (AGENT)                                │   │
│  │  ───────────────────────────────────────────────────────────    │   │
│  │  • Agent behavior and intent security                            │   │
│  │  • Tool / skill governance                                       │   │
│  │  • Multi-agent collaboration security                            │   │
│  │  • Human-agent trust boundary                                    │   │
│  └─────────────────────────────────────────────────────────────────┘   │
│                              │ depends on                               │
│                              ▼                                          │
│  Model Layer                                                             │
│  ┌─────────────────────────────────────────────────────────────────┐   │
│  │  ext-13: AI/LLM Security (AI)                                    │   │
│  │  ───────────────────────────────────────────────────────────    │   │
│  │  • Prompt injection protection                                   │   │
│  │  • Output validation                                             │   │
│  │  • Model access control                                          │   │
│  │  • Data isolation                                                │   │
│  └─────────────────────────────────────────────────────────────────┘   │
│                                                                          │
│  Relationship: ext-16 EXTENDS ext-13 (Agent builds on LLM)              │
│  Cross-references: AGENT-01<->AI-01, AGENT-02<->AI-05, AGENT-04<->AI-04 │
│                                                                          │
└─────────────────────────────────────────────────────────────────────────┘
```

---

## Version History

| Version | Date | Changes |
|---------|------|---------|
| 1.0 | 2026-01-03 | Initial release based on OWASP Agentic Top 10 2026 |
| 1.1 | 2026-03-16 | Add evasion/obfuscation detection (AGENT-09), embedding injection concepts (AGENT-04), MCP protocol controls (AGENT-02). Integrated from skill-audit KB |

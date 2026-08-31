# principal-review rubric

The single source of truth for both gates. One sentence per line.

## Core (language-agnostic)

### Scalability and memory
Does memory footprint grow with input size?
Prefer streaming over materializing whole files/collections (the "1 billion rows" test).
Use bounded buffers; never read an unbounded input fully into memory.

### Algorithmic complexity
Flag hidden O(n^2), repeated work inside loops, and N+1 queries.
Prefer set/map lookups over nested scans.

### I/O and batching
Prefer batch operations over row-by-row I/O.
Reuse connections and resources; avoid per-item connect/open.
Respect backpressure on streams.

### Resource lifecycle
Close files, connections, and cancel goroutines/threads.
Ensure cleanup happens on error paths, not only the happy path.

### Maintainability
One responsibility per function/file; split when a file grows unwieldy.
Clear names; low coupling; no copy-paste; YAGNI without duplication.

### Silent failures
Flag swallowed errors, empty catch blocks, and ignored return values.

## Language cheat-sheets

### Go
Unbounded slice growth; goroutine leaks; missing context cancellation.
`defer` inside loops; `io.ReadAll` on large bodies.

### Python
`pandas.read_csv` without `chunksize`; `.readlines()`/`f.read()` on large files.
N+1 ORM access; materialized lists where a generator fits; missing `executemany`/`bulk_create`.

### TypeScript / Node
Buffering whole streams; missing backpressure.
`Promise.all` over unbounded arrays; synchronous `fs` calls in hot paths.

## Finding format
Return findings severity-ranked, most severe first, each as:
`{ file:line, category, why it fails at scale or maintainability, concrete fix }`.
Return an explicit "no findings" when the code passes.

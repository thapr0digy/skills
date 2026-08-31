#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
F="$ROOT/references/rubric.md"
for h in "Scalability and memory" "Algorithmic complexity" "I/O and batching" \
         "Resource lifecycle" "Maintainability" "Silent failures" \
         "### Go" "### Python" "### TypeScript" "Finding format"; do
  grep -qF "$h" "$F" || { echo "FAIL: missing '$h'"; exit 1; }
done
echo "PASS: rubric complete"

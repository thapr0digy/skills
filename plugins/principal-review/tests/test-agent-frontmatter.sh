#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
F="$ROOT/agents/principal-reviewer.md"
head -20 "$F" | grep -q '^name: principal-reviewer$' || { echo "FAIL: name"; exit 1; }
head -20 "$F" | grep -q '^tools:' || { echo "FAIL: tools"; exit 1; }
head -20 "$F" | grep -q '^model:' || { echo "FAIL: model"; exit 1; }
grep -qF 'rubric' "$F" || { echo "FAIL: must reference the rubric"; exit 1; }
echo "PASS: agent frontmatter"

#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
F="$ROOT/skills/principal-design-review/SKILL.md"
head -20 "$F" | grep -q '^name: principal-design-review$' || { echo "FAIL: name"; exit 1; }
head -20 "$F" | grep -q '^description:' || { echo "FAIL: description"; exit 1; }
for v in "sound" "risks" "must-revise"; do
  grep -qF "$v" "$F" || { echo "FAIL: missing verdict '$v'"; exit 1; }
done
grep -qF 'rubric' "$F" || { echo "FAIL: must reference the rubric"; exit 1; }
echo "PASS: skill frontmatter"

#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
HOOK="$ROOT/scripts/principal-review-stop.sh"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
git -C "$TMP" init -q
git -C "$TMP" config user.email t@t.t
git -C "$TMP" config user.name t
printf 'x\n' > "$TMP/seed.txt"
git -C "$TMP" add -A
git -C "$TMP" commit -qm seed

run() { printf '%s' "$1" | "$HOOK"; }  # echoes hook stdout

# Case 1: re-entrant stop -> silent
out="$(run "{\"stop_hook_active\":true,\"cwd\":\"$TMP\"}")"
[ -z "$out" ] || { echo "FAIL case1: expected silence, got: $out"; exit 1; }

# Case 2: docs-only change -> silent
printf 'hello\n' > "$TMP/notes.md"
out="$(run "{\"stop_hook_active\":false,\"cwd\":\"$TMP\"}")"
[ -z "$out" ] || { echo "FAIL case2: docs-only should be silent, got: $out"; exit 1; }

# Case 3: code change -> block JSON naming reviewer + rubric
printf 'def f():\n    pass\n' > "$TMP/app.py"
out="$(run "{\"stop_hook_active\":false,\"cwd\":\"$TMP\"}")"
echo "$out" | jq -e '.decision=="block"' >/dev/null || { echo "FAIL case3: no block decision"; exit 1; }
echo "$out" | jq -e '.reason|test("principal-reviewer")' >/dev/null || { echo "FAIL case3: reason missing reviewer"; exit 1; }
echo "$out" | jq -e '.reason|test("rubric.md")' >/dev/null || { echo "FAIL case3: reason missing rubric path"; exit 1; }

# Case 4: non-git cwd -> silent, no crash
out="$(run "{\"stop_hook_active\":false,\"cwd\":\"$TMP/does-not-exist\"}")"
[ -z "$out" ] || { echo "FAIL case4: expected silence for non-git dir"; exit 1; }

echo "PASS: stop hook (4 cases)"

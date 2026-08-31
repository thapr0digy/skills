#!/usr/bin/env bash
# principal-review Stop hook.
# On task completion, if code changed, block once and instruct the agent to
# run the principal-reviewer subagent over the diff. Deterministic only.
set -euo pipefail

PLUGIN_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
RUBRIC="$PLUGIN_ROOT/references/rubric.md"

input="$(cat)"

# Built-in infinite-loop guard: if this stop was already produced by a prior
# Stop-hook block, do nothing.
if [ "$(printf '%s' "$input" | jq -r '.stop_hook_active // false')" = "true" ]; then
  exit 0
fi

cwd="$(printf '%s' "$input" | jq -r '.cwd // empty')"
[ -n "$cwd" ] || exit 0
git -C "$cwd" rev-parse --git-dir >/dev/null 2>&1 || exit 0

# Changed files (staged, unstaged, untracked) since task start.
changed="$(git -C "$cwd" status --porcelain=v1 2>/dev/null | sed 's/^...//')" || exit 0
[ -n "$changed" ] || exit 0

# Anything not in the docs/config skip-list counts as code.
code_changed=""
while IFS= read -r f; do
  [ -n "$f" ] || continue
  case "$(basename "$f")" in
    *.md|*.markdown|*.txt|*.rst|*.json|*.jsonc|*.yaml|*.yml|*.toml|*.ini|*.cfg|*.lock|*.svg|*.png|*.jpg|*.jpeg|*.gif|LICENSE|.gitignore|.gitattributes)
      continue ;;
  esac
  code_changed="yes"
  break
done <<EOF
$changed
EOF

[ -n "$code_changed" ] || exit 0

reason="Code changed in this task has not been reviewed for principal-level quality (performance, scalability, maintainability). Before finishing: dispatch the 'principal-reviewer' subagent over the current git diff in ${cwd}, giving it the rubric at ${RUBRIC}. Address any findings it returns, then stop."

jq -n --arg r "$reason" '{decision:"block", reason:$r}'
exit 0

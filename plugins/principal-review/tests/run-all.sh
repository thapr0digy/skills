#!/usr/bin/env bash
set -euo pipefail
D="$(cd "$(dirname "$0")" && pwd)"
for t in test-manifest.sh test-rubric.sh test-stop-hook.sh test-agent-frontmatter.sh test-skill-frontmatter.sh; do
  echo "== $t =="
  bash "$D/$t"
done
shellcheck "$D"/../scripts/*.sh "$D"/*.sh
echo "ALL PASS"

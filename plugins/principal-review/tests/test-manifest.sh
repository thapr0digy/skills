#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
jq -e '.name=="principal-review" and (.version|type=="string") and (.description|length>20)' \
  "$ROOT/.claude-plugin/plugin.json" >/dev/null
echo "PASS: manifest valid"

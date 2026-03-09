#!/usr/bin/env bash
set -euo pipefail
WORKSPACE="${2:-}"
if [[ "${1:-}" != "--workspace" || -z "$WORKSPACE" ]]; then
  echo "usage: doctor.sh --workspace <workspace>" >&2; exit 2
fi
[[ -f "$WORKSPACE/memory/CURRENT_EFFECTIVE_PLAN.md" ]] || { echo "MISS memory/CURRENT_EFFECTIVE_PLAN.md"; exit 3; }
echo "OK memory/CURRENT_EFFECTIVE_PLAN.md"
echo "[doctor] PASS"
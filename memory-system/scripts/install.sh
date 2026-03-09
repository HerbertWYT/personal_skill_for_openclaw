#!/usr/bin/env bash
set -euo pipefail
WORKSPACE="${2:-}"
if [[ "${1:-}" != "--workspace" || -z "$WORKSPACE" ]]; then
  echo "usage: install.sh --workspace <workspace>" >&2; exit 2
fi
BASE="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$WORKSPACE/memory"
if [[ ! -f "$WORKSPACE/memory/CURRENT_EFFECTIVE_PLAN.md" ]]; then
  cp -f "$BASE/templates/memory/CURRENT_EFFECTIVE_PLAN.md" "$WORKSPACE/memory/CURRENT_EFFECTIVE_PLAN.md"
fi
echo "[install] memory-system done"
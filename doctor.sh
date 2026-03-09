#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
usage: doctor.sh --workspace <workspace> [--all | --only <memory-system|context-system>]

默认：--all
EOF
}

WORKSPACE=""
MODE="all"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --workspace) WORKSPACE="${2:-}"; shift 2 ;;
    --all) MODE="all"; shift ;;
    --only) MODE="${2:-}"; shift 2 ;;
    -h|--help) usage; exit 0 ;;
    *) echo "[error] unknown arg: $1" >&2; usage; exit 2 ;;
  esac
done

if [[ -z "$WORKSPACE" ]]; then usage; exit 2; fi
if [[ "$MODE" != "all" && "$MODE" != "memory-system" && "$MODE" != "context-system" ]]; then
  echo "[error] invalid --only: $MODE" >&2; usage; exit 2
fi

BASE="$(cd "$(dirname "$0")" && pwd)"

if [[ "$MODE" == "all" || "$MODE" == "memory-system" ]]; then
  bash "$BASE/memory-system/scripts/doctor.sh" --workspace "$WORKSPACE"
fi
if [[ "$MODE" == "all" || "$MODE" == "context-system" ]]; then
  bash "$BASE/context-system/scripts/doctor.sh" --workspace "$WORKSPACE"
fi

echo "[doctor] governance-pack PASS (mode=$MODE)"
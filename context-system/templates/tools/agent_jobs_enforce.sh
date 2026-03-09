#!/usr/bin/env bash
set -euo pipefail
MODE=""; ROOT="$HOME/Documents/Agent_Jobs"; TASK=""; AGENTS=""; AGENT=""; TASK_DIR=""; TARGET=""
while [[ $# -gt 0 ]]; do
  case "$1" in
    --mode) MODE="$2"; shift 2 ;;
    --root) ROOT="$2"; shift 2 ;;
    --task) TASK="$2"; shift 2 ;;
    --agents) AGENTS="$2"; shift 2 ;;
    --agent) AGENT="$2"; shift 2 ;;
    --task-dir) TASK_DIR="$2"; shift 2 ;;
    --target) TARGET="$2"; shift 2 ;;
    *) echo "unknown arg: $1"; exit 2 ;;
  esac
done

case "$MODE" in
  start)
    NOW="$(date +%Y/%m)"; TID="TASK-$(date +%Y%m%d-%H%M%S)"; SAFE="$(echo "$TASK"|tr ' ' '-'|sed 's#[^[:alnum:]_-]##g')"
    OUT=""; IFS=',' read -ra arr <<< "$AGENTS"
    for a in "${arr[@]}"; do a="${a// /}"; D="$ROOT/$NOW/$a/$TID-$SAFE"; mkdir -p "$D"/{input,work,output,log}; [[ "$a" == "$AGENT" ]] && OUT="$D"; done
    [[ -n "$OUT" ]] || { echo "FAIL: no agent dir"; exit 3; }
    echo "$OUT" ;;
  check)
    [[ -d "$TASK_DIR" ]] || { echo "DENY: task-dir not found"; exit 2; }
    [[ "$(basename "$(dirname "$TASK_DIR")")" == "$AGENT" ]] || { echo "DENY: agent mismatch"; exit 2; }
    python3 - <<PY
from pathlib import Path
b=Path('$TASK_DIR').expanduser().resolve();t=Path('$TARGET').expanduser().resolve()
print('PASS' if (t==b or b in t.parents) else 'DENY')
PY
    ;;
  *) echo "usage: --mode start|check"; exit 2 ;;
esac

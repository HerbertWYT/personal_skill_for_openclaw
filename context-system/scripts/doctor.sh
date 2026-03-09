#!/usr/bin/env bash
set -euo pipefail
WORKSPACE="${2:-}"
if [[ "${1:-}" != "--workspace" || -z "$WORKSPACE" ]]; then
  echo "usage: doctor.sh --workspace <workspace>" >&2; exit 2
fi
for f in docs/MEMORY_CONTEXT_PROTOCOL.md tools/commit_guard.sh .githooks/pre-commit tools/install_hooks.sh tools/agent_jobs_enforce.sh docs/COMMIT_POLICY.md docs/AGENT_JOBS_ENFORCEMENT.md; do
  [[ -f "$WORKSPACE/$f" ]] || { echo "MISS $f"; exit 3; }
  echo "OK $f"
done
echo "[doctor] PASS"
#!/usr/bin/env bash
set -euo pipefail
WORKSPACE="${2:-}"
if [[ "${1:-}" != "--workspace" || -z "$WORKSPACE" ]]; then
  echo "usage: install.sh --workspace <workspace>" >&2; exit 2
fi
BASE="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$WORKSPACE/tools" "$WORKSPACE/docs" "$WORKSPACE/.githooks"
cp -f "$BASE/templates/docs/MEMORY_CONTEXT_PROTOCOL.md" "$WORKSPACE/docs/MEMORY_CONTEXT_PROTOCOL.md"
cp -f "$BASE/templates/tools/commit_guard.sh" "$WORKSPACE/tools/commit_guard.sh"
cp -f "$BASE/templates/.githooks/pre-commit" "$WORKSPACE/.githooks/pre-commit"
cp -f "$BASE/templates/tools/install_hooks.sh" "$WORKSPACE/tools/install_hooks.sh"
cp -f "$BASE/templates/tools/agent_jobs_enforce.sh" "$WORKSPACE/tools/agent_jobs_enforce.sh"
cp -f "$BASE/templates/docs/COMMIT_POLICY.md" "$WORKSPACE/docs/COMMIT_POLICY.md"
cp -f "$BASE/templates/docs/AGENT_JOBS_ENFORCEMENT.md" "$WORKSPACE/docs/AGENT_JOBS_ENFORCEMENT.md"
chmod +x "$WORKSPACE/tools/commit_guard.sh" "$WORKSPACE/.githooks/pre-commit" "$WORKSPACE/tools/install_hooks.sh" "$WORKSPACE/tools/agent_jobs_enforce.sh"
(
  cd "$WORKSPACE"
  bash tools/install_hooks.sh
)
echo "[install] context-system done"
#!/usr/bin/env bash
set -euo pipefail

STAGED=$(git diff --cached --name-only | wc -l | tr -d ' ')
[[ "$STAGED" != "0" ]] || { echo "[guard] FAIL: no staged files"; exit 2; }

if command -v rg >/dev/null 2>&1; then
  RULE_CHANGED=$(git diff --cached --name-only | rg -n "CURRENT_EFFECTIVE_PLAN.md|SOUL.md|AGENTS.md|openclaw.json|jobs.json" -S || true)
  MEM_CHANGED=$(git diff --cached --name-only | rg -n "memory/[0-9]{4}-[0-9]{2}-[0-9]{2}\.md" -S || true)
else
  RULE_CHANGED=$(git diff --cached --name-only | grep -E "CURRENT_EFFECTIVE_PLAN.md|SOUL.md|AGENTS.md|openclaw.json|jobs.json" || true)
  MEM_CHANGED=$(git diff --cached --name-only | grep -E "memory/[0-9]{4}-[0-9]{2}-[0-9]{2}\.md" || true)
fi

if [[ -n "$RULE_CHANGED" && -z "$MEM_CHANGED" ]]; then
  echo "[guard] FAIL: rule changed but no memory daily entry"; exit 3
fi

echo "[guard] PASS"

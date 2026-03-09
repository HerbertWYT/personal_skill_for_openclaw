#!/usr/bin/env bash
set -euo pipefail
if [[ -d .git ]]; then
  git config core.hooksPath .githooks
  echo "hooksPath set to .githooks"
else
  echo "skip hooksPath: not a git repo"
fi

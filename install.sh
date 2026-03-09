#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
usage: install.sh --workspace <workspace> [--all | --only <memory-system|context-system>] [--auto-install <prompt|yes|no>]

默认：--all --auto-install prompt
EOF
}

WORKSPACE=""
MODE="all"
AUTO_INSTALL="prompt"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --workspace) WORKSPACE="${2:-}"; shift 2 ;;
    --all) MODE="all"; shift ;;
    --only) MODE="${2:-}"; shift 2 ;;
    --auto-install) AUTO_INSTALL="${2:-}"; shift 2 ;;
    -h|--help) usage; exit 0 ;;
    *) echo "[error] unknown arg: $1" >&2; usage; exit 2 ;;
  esac
done

if [[ -z "$WORKSPACE" ]]; then usage; exit 2; fi
if [[ "$MODE" != "all" && "$MODE" != "memory-system" && "$MODE" != "context-system" ]]; then
  echo "[error] invalid --only: $MODE" >&2; usage; exit 2
fi
if [[ "$AUTO_INSTALL" != "prompt" && "$AUTO_INSTALL" != "yes" && "$AUTO_INSTALL" != "no" ]]; then
  echo "[error] invalid --auto-install: $AUTO_INSTALL" >&2; usage; exit 2
fi

BASE="$(cd "$(dirname "$0")" && pwd)"

install_cmd_for() {
  local dep="$1"
  if command -v brew >/dev/null 2>&1; then echo "brew install $dep"; return; fi
  if command -v apt-get >/dev/null 2>&1; then echo "sudo apt-get update && sudo apt-get install -y $dep"; return; fi
  if command -v yum >/dev/null 2>&1; then echo "sudo yum install -y $dep"; return; fi
  if command -v winget >/dev/null 2>&1; then
    case "$dep" in
      python3) echo "winget install -e --id Python.Python.3" ;;
      bash) echo "winget install -e --id Git.Git" ;;
      git) echo "winget install -e --id Git.Git" ;;
      rg) echo "winget install -e --id BurntSushi.ripgrep.MSVC" ;;
      *) echo "" ;;
    esac
    return
  fi
  if command -v choco >/dev/null 2>&1; then
    case "$dep" in
      python3) echo "choco install -y python" ;;
      *) echo "choco install -y $dep" ;;
    esac
    return
  fi
  if command -v scoop >/dev/null 2>&1; then
    case "$dep" in
      python3) echo "scoop install python" ;;
      *) echo "scoop install $dep" ;;
    esac
    return
  fi
  echo ""
}

try_install_dep() {
  local dep="$1" cmd
  cmd="$(install_cmd_for "$dep")"
  if [[ -z "$cmd" ]]; then
    echo "[warn] 未找到可用包管理器，无法自动安装 $dep。请手动安装后重试。"
    return 1
  fi
  echo "[action] 将尝试安装依赖: $dep"
  echo "[cmd] $cmd"
  bash -lc "$cmd"
}

ensure_dep() {
  local dep="$1" required="$2"
  if command -v "$dep" >/dev/null 2>&1; then echo "[env] $dep: 有"; return 0; fi
  if [[ "$required" != "required" ]]; then echo "[env] $dep: 无（可选）"; return 0; fi

  echo "[env] $dep: 无（必需）"
  case "$AUTO_INSTALL" in
    yes) try_install_dep "$dep" || return 1 ;;
    no) echo "[error] 缺少必需依赖: $dep（auto-install=no）" >&2; return 1 ;;
    prompt)
      if [[ -t 0 ]]; then
        read -r -p "当前环境缺少必需依赖 '$dep'。需不需要我帮你安装：Y/N " ans
        ans="${ans:-N}"
        if [[ "$ans" =~ ^[Yy]$ ]]; then try_install_dep "$dep" || return 1
        else echo "[error] 用户选择不安装，无法继续。" >&2; return 1; fi
      else
        echo "[error] 非交互环境且缺少必需依赖: $dep，请先手动安装。" >&2
        return 1
      fi
      ;;
  esac

  command -v "$dep" >/dev/null 2>&1 || { echo "[error] 依赖安装后仍不可用: $dep" >&2; return 1; }
  echo "[env] $dep: 已安装"
}

env_check() {
  echo "[check] 基础环境检测开始"
  ensure_dep bash required
  ensure_dep python3 required
  ensure_dep git optional
  ensure_dep rg optional
  echo "[check] 基础环境检测完成"
}

run_install() {
  local skill="$1"
  bash "$BASE/$skill/scripts/install.sh" --workspace "$WORKSPACE"
  bash "$BASE/$skill/scripts/doctor.sh" --workspace "$WORKSPACE"
}

env_check

if [[ "$MODE" == "all" || "$MODE" == "memory-system" ]]; then run_install memory-system; fi
if [[ "$MODE" == "all" || "$MODE" == "context-system" ]]; then run_install context-system; fi

echo "[install] governance-pack done (mode=$MODE)"
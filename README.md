# OpenClaw Governance Skill Pack

把治理能力拆成两个可独立安装的 Skill：
- `memory-system`（记忆系统）
- `context-system`（上下文系统）

---

## ✨ 快速体验（融合版）

### 路径 A：OpenClaw 代办（推荐）

把下面这段直接发给你的 OpenClaw 助手：

```text
请帮我完成 openclaw-governance-pack 的安装与验证。
目标 workspace：/path/to/workspace
安装模式：--all
验证要求：执行 doctor 并回传结果
```

可把安装模式替换为：
- `--only memory-system`
- `--only context-system`

### 路径 B：传统命令行（手动）

手动命令请直接看下一节 **「安装（详细参数）」** 与 **「验证（doctor）」**。

> 两条路径本质一致：
> - 路径 A 是“让 OpenClaw 替你执行”
> - 路径 B 是“你自己在终端执行”

---

## 安装（详细参数）

> 顶层安装器：`skills/openclaw-governance-pack/install.sh`

### 1) 全量安装（默认）
```bash
bash skills/openclaw-governance-pack/install.sh \
  --workspace /path/to/workspace \
  --all
```

### 2) 只安装记忆系统
```bash
bash skills/openclaw-governance-pack/install.sh \
  --workspace /path/to/workspace \
  --only memory-system
```

### 3) 只安装上下文系统
```bash
bash skills/openclaw-governance-pack/install.sh \
  --workspace /path/to/workspace \
  --only context-system
```

### 4) 依赖自动安装策略
```bash
# 默认：缺依赖时询问 Y/N
bash skills/openclaw-governance-pack/install.sh --workspace /path/to/workspace --all --auto-install prompt

# 自动尝试安装依赖
bash skills/openclaw-governance-pack/install.sh --workspace /path/to/workspace --all --auto-install yes

# 不自动安装，缺依赖直接失败
bash skills/openclaw-governance-pack/install.sh --workspace /path/to/workspace --all --auto-install no
```

---

## 验证（doctor）

### 验证全部
```bash
bash skills/openclaw-governance-pack/doctor.sh \
  --workspace /path/to/workspace \
  --all
```

### 只验证记忆系统
```bash
bash skills/openclaw-governance-pack/doctor.sh \
  --workspace /path/to/workspace \
  --only memory-system
```

### 只验证上下文系统
```bash
bash skills/openclaw-governance-pack/doctor.sh \
  --workspace /path/to/workspace \
  --only context-system
```

---

## 在 OpenClaw 中安装/启用

1. 把目录放到：`~/.agents/skills/openclaw-governance-pack/`
2. 在对应 agent 的 skill 列表里启用
3. 按需选择安装模式（`--all` / `--only`）
4. 执行 doctor 并回传结果

> 说明：
> - “放到 skills 目录 + 启用”是接入
> - “执行 install.sh”是初始化目标 workspace

---

## 系统架构说明

### 1) 分层定位
- **memory-system（记忆层）**
  - 输出：`memory/CURRENT_EFFECTIVE_PLAN.md`
  - 作用：统一当前有效方案的记忆落盘结构

- **context-system（上下文与执行守卫层）**
  - 输出：
    - `docs/MEMORY_CONTEXT_PROTOCOL.md`
    - `tools/commit_guard.sh`
    - `.githooks/pre-commit`
    - `tools/install_hooks.sh`
    - `tools/agent_jobs_enforce.sh`
    - `docs/COMMIT_POLICY.md`
    - `docs/AGENT_JOBS_ENFORCEMENT.md`
  - 作用：统一上下文读取协议 + 执行门禁

### 2) 顶层编排器
- `install.sh`：统一安装入口（`--all` / `--only`）
- `doctor.sh`：统一验收入口（`--all` / `--only`）
- 安装前依赖检查：必需 `bash`、`python3`；可选 `git`、`rg`
- 缺必需依赖时支持 `Y/N` 交互自动安装

### 3) 组合策略
- 只要记忆能力：`--only memory-system`
- 只要上下文与门禁：`--only context-system`
- 完整治理闭环：`--all`

---

## 基础环境检测

安装前会输出环境状态：
- 必需：`bash`、`python3`
- 可选：`git`、`rg`

缺少必需依赖时会提示：

> `当前环境缺少必需依赖 'xxx'。需不需要我帮你安装：Y/N`

---

## 兼容性
- 兼容 OpenClaw workspace：macOS / Linux / Windows
- Windows 建议：Git Bash 或 WSL（并安装 `bash`、`python3`）
- 非 git 仓库场景：hooksPath 会自动跳过，不报错
---
name: context-system
description: OpenClaw 上下文系统 Skill（上下文协议 + 执行守卫）。
---

# context-system

## 目标
提供上下文读取协议与执行守卫能力，降低上下文跑偏与执行失控。

## 安装
```bash
bash skills/openclaw-governance-pack/context-system/scripts/install.sh --workspace <workspace>
```

## 提供内容
- `docs/MEMORY_CONTEXT_PROTOCOL.md`
- `tools/commit_guard.sh`
- `.githooks/pre-commit`
- `tools/install_hooks.sh`
- `tools/agent_jobs_enforce.sh`
- `docs/COMMIT_POLICY.md`
- `docs/AGENT_JOBS_ENFORCEMENT.md`

## 验证
```bash
bash skills/openclaw-governance-pack/context-system/scripts/doctor.sh --workspace <workspace>
```
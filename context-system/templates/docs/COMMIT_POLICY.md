# COMMIT_POLICY

提交标题：`<type>(<scope>): <summary>`

type: `rule|fix|feat|audit|revert`

- 提交前自动执行 `tools/commit_guard.sh`
- 改规则必须同步更新 `memory/YYYY-MM-DD.md`
- 回滚用 `git revert <commit>`

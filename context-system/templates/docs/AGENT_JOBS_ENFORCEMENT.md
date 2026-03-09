# AGENT_JOBS_ENFORCEMENT

1) 初始化任务目录：
```bash
bash tools/agent_jobs_enforce.sh --mode start --task "任务名" --agents main --agent main
```

2) 写文件前校验路径：
```bash
bash tools/agent_jobs_enforce.sh --mode check --task-dir <task_dir> --agent main --target <file>
```

3) 非 PASS 立即失败。

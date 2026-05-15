# 项目协作规则

## Git Commit

当需要提交代码时，请遵守本项目的统一提交规范：

```text
.codex/commit-rules.md
```

额外要求：

- 提交前必须确认变更范围。
- 只提交与当前任务相关的文件。
- 不要回滚或覆盖用户已有改动，除非用户明确要求。
- commit message 必须使用 Conventional Commits。
- 提交前优先运行本项目已有验证命令。

## 项目验证命令

请根据项目实际情况补充：

```bash
# npm run typecheck
# npm run build
# npm test
```


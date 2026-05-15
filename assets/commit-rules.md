# Git Commit 规范

当你在本项目中提交代码时，必须遵守以下规则。

## 提交前检查

1. 查看当前仓库状态：

```bash
git status --short
```

2. 检查未暂存变更：

```bash
git diff
```

3. 检查已暂存变更：

```bash
git diff --cached
```

4. 只提交与当前用户任务直接相关的文件。
5. 不要回滚、删除或覆盖用户已有改动，除非用户明确要求。
6. 如果发现无关变更，保持原样，不要纳入本次 commit。

## Commit Message 格式

必须使用 Conventional Commits：

```text
<type>(<scope>): <subject>
```

`scope` 可以省略：

```text
<type>: <subject>
```

常用 `type`：

- `feat`: 新功能
- `fix`: 修复问题
- `docs`: 文档
- `style`: 格式调整，不影响逻辑
- `refactor`: 重构
- `perf`: 性能优化
- `test`: 测试
- `build`: 构建系统或依赖
- `ci`: CI/CD
- `chore`: 杂项维护
- `revert`: 回滚提交

示例：

```text
feat(auth): add token refresh
fix(api): handle empty response body
docs: update local startup guide
chore(deps): upgrade vite
```

## Subject 要求

- 使用英文。
- 首字母小写，专有名词除外。
- 使用祈使句或简洁动宾短语。
- 末尾不加句号。
- 总长度建议不超过 72 个字符。

## 验证要求

提交前尽量运行项目已有验证命令，例如：

```bash
npm run test
npm run build
pnpm lint
cargo test
dotnet test
```

如果无法运行验证命令，需要在最终回复中说明原因。

## 最终回复要求

提交完成后，最终回复必须包含：

- commit hash
- commit message
- 已运行的验证命令
- 未运行验证时的原因


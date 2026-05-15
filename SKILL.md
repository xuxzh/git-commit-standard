---
name: git-commit-standard
description: Initialize or refresh shared Git commit standards in a local project. Use when the user asks to set up AI commit rules, initialize git commit conventions, add Conventional Commits validation, create AGENTS.md commit guidance, or make future AI commits follow one standard across repositories.
---

# Git Commit Standard

## Workflow

1. Confirm the current directory is the target project or move to the user-specified project path.
2. Resolve paths relative to this skill directory, then run:

```bash
/Users/xuxz/.codex/skills/git-commit-standard/scripts/install_git_commit_standard.sh
```

3. If the script reports that `AGENTS.md` already exists, inspect the existing file and merge the commit guidance from `assets/AGENTS.md` without deleting unrelated project guidance.
4. If the project is a Node.js project and lacks commitlint dependencies, tell the user which package-manager command to run or install them if the user asked for full setup.
5. Verify the result with:

```bash
git status --short
test -f .codex/commit-rules.md
test -x .git/hooks/commit-msg
```

## Commit Rules

After initialization, future commits in that project must follow `.codex/commit-rules.md`.

Before committing:

- Inspect `git status --short`, `git diff`, and `git diff --cached`.
- Stage only files related to the user's current task.
- Do not revert or overwrite user changes unless explicitly asked.
- Use Conventional Commits, for example `feat(auth): add token refresh`.
- Run the project's existing validation command when practical.

After committing, report the commit hash, message, and validation result.

## Notes

- The installer copies project-local files so each repository remains self-contained.
- The `commit-msg` hook uses `npx --no -- commitlint --edit "$1"` when `npx` is available.
- If `npx` is missing, the hook warns and allows the commit so non-Node repositories are not blocked.

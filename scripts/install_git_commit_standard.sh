#!/bin/sh
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
SKILL_DIR=$(CDPATH= cd -- "$SCRIPT_DIR/.." && pwd)
ASSET_DIR="$SKILL_DIR/assets"

if ! git_root=$(git rev-parse --show-toplevel 2>/dev/null); then
  echo "Error: current directory is not inside a Git repository." >&2
  exit 1
fi

cd "$git_root"

mkdir -p .codex
cp "$ASSET_DIR/commit-rules.md" .codex/commit-rules.md

cp "$ASSET_DIR/commitlint.config.cjs" commitlint.config.cjs

mkdir -p .git/hooks
cp "$ASSET_DIR/commit-msg" .git/hooks/commit-msg
chmod +x .git/hooks/commit-msg

if [ ! -f AGENTS.md ]; then
  cp "$ASSET_DIR/AGENTS.md" AGENTS.md
  echo "Created AGENTS.md"
else
  echo "AGENTS.md already exists; merge commit guidance from:"
  echo "$ASSET_DIR/AGENTS.md"
fi

echo "Installed Git commit standard in: $git_root"
echo "Installed files:"
echo "  .codex/commit-rules.md"
echo "  commitlint.config.cjs"
echo "  .git/hooks/commit-msg"


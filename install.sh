#!/usr/bin/env bash
# Symlink this repo's global instructions and skills into each agent's config directory.
# Safe to re-run. An existing real file is moved aside to <name>.bak.<timestamp>.
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STAMP="$(date +%Y%m%d%H%M%S)"

link() {
  local src="$1" dest="$2"
  mkdir -p "$(dirname "$dest")"
  if [ -L "$dest" ]; then
    if [ "$(readlink "$dest")" = "$src" ]; then
      echo "ok      $dest"
      return
    fi
    rm "$dest"
  elif [ -e "$dest" ]; then
    mv "$dest" "$dest.bak.$STAMP"
    echo "backup  $dest -> $dest.bak.$STAMP"
  fi
  ln -s "$src" "$dest"
  echo "link    $dest -> $src"
}

# Global instructions
link "$REPO/AGENTS.md" "$HOME/.claude/CLAUDE.md"   # Claude Code
link "$REPO/AGENTS.md" "$HOME/.codex/AGENTS.md"    # Codex

# Shell functions
link "$REPO/shell/fish/cw.fish" "$HOME/.config/fish/functions/cw.fish"  # cw: Claude in a worktree, in a Rex tab

# Skills: link each one individually so skills installed by other tools are left alone.
for skill in "$REPO"/skills/*/; do
  name="$(basename "$skill")"
  link "${skill%/}" "$HOME/.claude/skills/$name"  # Claude Code
  link "${skill%/}" "$HOME/.agents/skills/$name"  # Codex (and other agents using ~/.agents)
done

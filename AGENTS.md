# Global agent instructions

These instructions apply to every project. Agent-specific files (`~/.claude/CLAUDE.md`,
`~/.codex/AGENTS.md`, ...) are symlinks to this file. See README.md.

## Commits and pull requests

Before writing any git commit message or pull request description, load and follow the
`commit-and-pr` skill. In short:

- Commit messages: a subject line, a brief summary of *why* the change was made, then a short
  bullet list of a few highlights. No `<details>` block.
- PR descriptions: the same why-summary and highlights, then a collapsed
  `<details><summary>` block at the bottom holding the details the agent needed to make the change.

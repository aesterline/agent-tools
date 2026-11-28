# agent-tools

My global agent instructions and skills, shared across coding agents (Claude Code, Codex, ...).

```
AGENTS.md          global instructions for every agent
skills/<name>/     skills (SKILL.md format)
install.sh         symlinks everything into each agent's config directory
```

## Install

```sh
./install.sh
```

| Repo path         | Linked to                                                  |
| ----------------- | ---------------------------------------------------------- |
| `AGENTS.md`       | `~/.claude/CLAUDE.md`, `~/.codex/AGENTS.md`                |
| `skills/<name>/`  | `~/.claude/skills/<name>`, `~/.agents/skills/<name>`         |

Re-run after adding a skill. Existing real files are moved aside to `*.bak.<timestamp>`, never deleted.

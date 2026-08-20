# agents

Everything the coding agents on this machine read: my personal instructions and
my shared skills. Written once here, symlinked into every agent.

```
~/.config/agents/
├── AGENTS.md          personal instructions — shared by every agent
├── CLAUDE.md          Claude Code only; imports AGENTS.md
├── skills/<name>/     one folder per skill, with a SKILL.md
└── sync.sh            the linker
```

## Instructions

`AGENTS.md` is the source of truth and every agent gets a symlink to it. It has
to be plain, self-contained markdown: the `@file` import syntax is Claude Code
specific, so nothing else would resolve it.

| Agent | Reads | Gets |
|---|---|---|
| Claude Code | `~/.claude/CLAUDE.md` | `CLAUDE.md` ✔ verified |
| Codex | `~/.codex/AGENTS.md` | `AGENTS.md` ✔ verified |
| opencode | `~/.config/opencode/AGENTS.md` | `AGENTS.md` ✔ verified |
| Cursor | `~/.cursor/AGENTS.md` | `AGENTS.md` — best effort |
| Gemini CLI | `~/.gemini/GEMINI.md` | `AGENTS.md` — best effort |

Claude Code gets `CLAUDE.md` instead, which pulls the shared file in and adds
what only applies to it:

```markdown
@~/.config/agents/AGENTS.md
```

Those `~`-rooted imports resolve regardless of the symlink, which is why they
are written that way rather than as relative paths.

Keep `AGENTS.md` short — every agent pays for it on every session. Tool-specific
guidance goes in that tool's file; project-specific guidance goes in that
project's own `AGENTS.md`.

## Skills

A skill is a folder with a `SKILL.md` — YAML frontmatter (`name`,
`description`) plus markdown. Claude Code, Codex, Cursor and opencode all read
the same format, so `skills/<name>/` is the source of truth and each agent gets
a symlink.

- `description` is the whole pitch — it is the only thing loaded until the agent
  decides to open the skill. Say what it does *and* when to use it, using the
  words you would actually type.
- Keep `SKILL.md` short; push long reference material into sibling files and
  link them, they are read on demand.
- Project-specific skills belong in that project's `.claude/skills/`, not here.

`./sync.sh edit` warns on save if the frontmatter is missing a `description` or
still carries the template's placeholder — that skill would never trigger.
Editing needs no re-sync: the agents read the file through a symlink.

## Usage

```sh
cd ~/.config/agents

./sync.sh                  # instructions + skills, into every agent
./sync.sh instructions     # just the instruction files
./sync.sh skills           # just the skills
./sync.sh status           # what is linked where
./sync.sh edit [name]      # open a skill's SKILL.md in $EDITOR (fzf picker if no name)
./sync.sh new <name>       # scaffold a skill, open it in $EDITOR, link it
./sync.sh rm <name>        # unlink a skill everywhere, then delete it
./sync.sh adopt <path>     # pull an existing skill dir in here, leave a symlink
./sync.sh unlink           # remove the symlinks; nothing here is touched
./sync.sh --dry-run        # print what it would do
```

`install.sh` runs `./sync.sh`, so a fresh `git clone` wires everything up.

Adding an agent is one line in `INSTRUCTIONS` or `SKILL_TARGETS` in
[`sync.sh`](sync.sh). A target is only used when its parent directory exists, so
listing an agent you have not installed is a harmless no-op.

## What this does not manage

Left alone, because another tool owns them:

- `~/.agents/skills/` — the shared store used by the [`skills`](https://github.com/vercel-labs/skills)
  CLI (`npx skills`), which does its own symlinking and keeps a lock file.
- Skills that ship with an agent (`~/.cursor/skills-cursor/`, `~/.codex/skills/.system/`).
- Plugin and vendor-installed skills.

Delete a skill with `./sync.sh rm <name>` — deleting the folder by hand leaves a
broken symlink in every agent. If that happens anyway, the next `./sync.sh`
prunes them: any symlink pointing into `skills/` whose target is gone gets
removed.

`sync.sh` never overwrites a directory or a symlink it did not create — it
reports the conflict and moves on. A pre-existing *file* at a destination is
moved to `<name>.pre-dotfiles` rather than deleted.

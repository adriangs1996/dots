# dots

My macOS environment, versioned directly as `~/.config`.

| Thing | Tool |
|---|---|
| Window manager | [AeroSpace](https://github.com/nikitabobko/AeroSpace) + [JankyBorders](https://github.com/FelixKratz/JankyBorders) |
| Status bar | [SketchyBar](https://github.com/FelixKratz/SketchyBar) |
| Terminal | [Ghostty](https://ghostty.org) |
| Editor | [Neovim](https://neovim.io) (LazyVim) |
| Multiplexer | tmux (+ tpm) |
| Terminal workspace | [Herdr](https://herdr.dev) (local source build) |
| Shell | zsh (oh-my-zsh; `~/.zshrc` is a stub that sources [`zsh/zshrc`](zsh/zshrc)) |
| Prompt | Starship |
| CLI niceties | bat, lsd, btop, fzf, ripgrep, fd, lazygit, gh-dash |
| Coding agents | [`agents/`](agents) — personal `AGENTS.md`/`CLAUDE.md` + skills, symlinked into Claude Code / Codex / Cursor / opencode |

## Install on a new machine

```sh
git clone https://github.com/adriangs1996/dots.git ~/.config && ~/.config/install.sh
```

The script is idempotent — re-run it whenever. It installs Homebrew if missing,
installs everything in the [`Brewfile`](Brewfile), bootstraps tmux plugins,
wires starship/zoxide into `~/.zshrc`, builds bat themes and starts the
sketchybar/borders services. If `~/.config` already has content, anything the
checkout would overwrite is backed up to `~/.config-backup-<timestamp>/` first.

A few things macOS won't let a script do — the installer prints them at the end
(Accessibility permissions for AeroSpace/borders and `gh auth login`).

## Local Herdr build

The bootstrap never installs the global Herdr release. It builds
`~/sandbox/herdr`, installs the resulting binary in `~/.local/bin/herdr`, and
links the local `herdr-reviewr` and `herdr-splits.nvim` development checkouts.
Neovim loads `~/sandbox/herdr-splits.nvim` directly when that directory exists.

The checkout locations can be changed with `HERDR_SOURCE_DIR`,
`HERDR_REVIEWR_DIR`, and `HERDR_SPLITS_DIR`. On a new machine, the installer can
clone them when the corresponding `HERDR_REPO_URL`, `HERDR_REVIEWR_REPO_URL`,
or `HERDR_SPLITS_REPO_URL` is set. Each repository also accepts an optional
`*_REPO_REF`. Until the development branches have durable remotes, a missing
checkout is reported and skipped instead of being replaced with an upstream
release.

## Coding agents

[`agents/`](agents) is everything the coding agents on this machine read, in one
place: my personal instructions and my shared skills. Written once there,
symlinked into each agent — see [its README](agents/README.md).

```
agents/
├── AGENTS.md    personal instructions, shared by every agent
├── CLAUDE.md    Claude Code only; imports AGENTS.md
├── skills/      one folder per skill, each with a SKILL.md
└── sync.sh      the linker
```

```sh
cd ~/.config/agents
./sync.sh                # link instructions + skills into every installed agent
./sync.sh status         # what is linked where
./sync.sh new my-skill   # scaffold a new skill
```

`install.sh` runs the sync, so a fresh `git clone` wires every agent up. Skills
installed by other tools (`npx skills`, plugins, vendor installers) are detected
and left alone.

## How this repo stays free of secrets

`~/.config` is full of app state and credentials (gcloud, gh, tokens, sqlite
databases...), so [`.gitignore`](.gitignore) uses a **whitelist**: everything is
ignored by default and only the directories listed there are tracked. API keys
for the shell live in `zsh/secrets.zsh`, which is explicitly gitignored — the
installer creates it from `zsh/secrets.zsh.example`. To start
tracking a new tool's config, add a `!/<dir>/` line — and check it for secrets
and hardcoded paths first.

Rules for tracked configs:

- No absolute paths — use `~` or `$HOME` so nothing breaks on another machine.
- No symlinks pointing outside the repo.
- Cloned plugin trees (e.g. `tmux/plugins/`) stay ignored; they're restored by
  their own plugin manager at install time.

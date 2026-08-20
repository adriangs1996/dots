#!/usr/bin/env bash
#
# Link this directory's agent configuration into every coding agent installed
# on this machine: the personal instruction files and the shared skills.
#
#   ~/.config/agents/AGENTS.md      <- personal instructions, all agents
#   ~/.config/agents/CLAUDE.md      <- Claude Code only (imports AGENTS.md)
#   ~/.config/agents/skills/<name>  <- one skill folder, shared by all agents
#
# Everything is wired up with symlinks, so editing the file here is the only
# step — no copying, no drift.
#
# Usage:
#   ./sync.sh                 link instructions + skills into every agent
#   ./sync.sh instructions    only the instruction files
#   ./sync.sh skills          only the skills
#   ./sync.sh status          show what is linked where
#   ./sync.sh edit [name]     open a skill's SKILL.md in $EDITOR (fzf picker)
#   ./sync.sh new <name>      scaffold a new skill from skills/.template/
#   ./sync.sh rm <name>       unlink a skill everywhere, then delete it
#   ./sync.sh adopt <path>    move an existing skill in here, then link
#   ./sync.sh unlink          remove the symlinks this script created
#   ./sync.sh --dry-run       (with sync/instructions/skills/unlink) print only
#
# Idempotent: safe to re-run at any time.

set -euo pipefail

AGENTS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="$AGENTS_DIR/skills"

log()  { printf '\033[1;34m==>\033[0m %s\n' "$*"; }
ok()   { printf '  \033[1;32m✓\033[0m %s\n' "$*"; }
skip() { printf '  \033[1;33m-\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33m!!\033[0m %s\n' "$*" >&2; }
die()  { printf '\033[1;31m!!\033[0m %s\n' "$*" >&2; exit 1; }
tilde() { printf '%s' "${1/#$HOME/\~}"; }

# --- where each agent reads its global instruction file ----------------------
# "label|destination|source file in this directory". Only used when the
# destination's parent directory already exists, so an agent that isn't
# installed is silently skipped.
#
# Verified against the shipped binaries/docs: claude code, codex, opencode.
# Best effort (harmless if the agent ignores the file): cursor, gemini.
INSTRUCTIONS=(
  "claude code|$HOME/.claude/CLAUDE.md|CLAUDE.md"
  "codex|$HOME/.codex/AGENTS.md|AGENTS.md"
  "opencode|$HOME/.config/opencode/AGENTS.md|AGENTS.md"
  "cursor|$HOME/.cursor/AGENTS.md|AGENTS.md"
  "gemini cli|$HOME/.gemini/GEMINI.md|AGENTS.md"
)

# --- where each agent looks for user-level skills ----------------------------
# Same "only if the parent dir exists" rule. Adding an agent is one line.
SKILL_TARGETS=(
  "claude code|$HOME/.claude/skills"
  "codex|$HOME/.codex/skills"
  "cursor|$HOME/.cursor/skills"
  "opencode|$HOME/.config/opencode/skills"
  "github copilot|$HOME/.config/github-copilot/skills"
  "amp|$HOME/.config/amp/skills"
  "gemini cli|$HOME/.gemini/skills"
  "zed|$HOME/.config/zed/skills"
  "windsurf|$HOME/.codeium/windsurf/skills"
  "droid|$HOME/.factory/skills"
  "crush|$HOME/.config/crush/skills"
)

DRY_RUN=0
run() { if [ "$DRY_RUN" = 1 ]; then printf '  would: %s\n' "$*"; else "$@"; fi; }

# --- helpers -----------------------------------------------------------------

# Every directory under skills/ holding a SKILL.md (dotdirs like .template skipped).
list_skills() {
  local d
  for d in "$SKILLS_DIR"/*/; do
    [ -f "${d}SKILL.md" ] || continue
    basename "$d"
  done
}

active_instructions() {
  local entry dest
  for entry in "${INSTRUCTIONS[@]}"; do
    dest="$(printf '%s' "$entry" | cut -d'|' -f2)"
    [ -d "$(dirname "$dest")" ] || continue
    printf '%s\n' "$entry"
  done
}

active_skill_targets() {
  local entry path
  for entry in "${SKILL_TARGETS[@]}"; do
    path="${entry##*|}"
    [ -d "$(dirname "$path")" ] || continue
    printf '%s\n' "$entry"
  done
}

# Point $2 at $1, refusing to clobber anything we don't own. A pre-existing
# real file is moved aside rather than deleted.
link_into() {
  local src="$1" dst="$2" current
  if [ -L "$dst" ]; then
    current="$(readlink "$dst")"
    if [ "$current" = "$src" ]; then ok "$(tilde "$dst") (already linked)"; return; fi
    if [ "${current#"$AGENTS_DIR"}" != "$current" ]; then
      run ln -sfn "$src" "$dst"; ok "$(tilde "$dst") (relinked)"; return
    fi
    skip "$(tilde "$dst") — symlink owned by something else ($current)"; return
  fi
  if [ -e "$dst" ]; then
    if [ -d "$dst" ]; then
      skip "$(tilde "$dst") — a real directory is already there"; return
    fi
    run mv "$dst" "$dst.pre-dotfiles"
    warn "$(tilde "$dst") existed — saved as $(tilde "$dst").pre-dotfiles"
  fi
  run ln -s "$src" "$dst"; ok "$(tilde "$dst")"
}

# Symlinks we own whose target is gone — left behind when a skill is deleted
# from the repo by hand. Cleaned up on every sync.
prune_orphans() {
  local entry dir link target found=0
  while IFS= read -r entry; do
    dir="${entry##*|}"
    [ -d "$dir" ] || continue
    while IFS= read -r link; do
      target="$(readlink "$link")"
      case "$target" in "$SKILLS_DIR"/*) ;; *) continue ;; esac
      [ -e "$link" ] && continue
      [ "$found" = 0 ] && { printf '\n\033[1mpruning orphaned links\033[0m\n'; found=1; }
      run rm "$link"; ok "$(tilde "$link") — target no longer in the repo"
    done < <(find "$dir" -maxdepth 1 -type l 2>/dev/null)
  done < <(active_skill_targets)
}

# $VISUAL/$EDITOR, falling back to vi. Left unquoted at the call site on
# purpose so an editor with flags (EDITOR="code -w") still works.
editor_cmd() { printf '%s' "${VISUAL:-${EDITOR:-vi}}"; }

# A skill is only as good as its frontmatter: the description is all an agent
# sees before deciding whether to load it. Warn instead of failing.
check_frontmatter() {
  local file="$1" desc
  grep -q '^name:' "$file"        || warn "$file has no 'name:' in its frontmatter"
  if ! grep -q '^description:' "$file"; then
    warn "$file has no 'description:' — no agent will ever trigger this skill"
    return
  fi
  desc="$(sed -n 's/^description: *//p' "$file" | head -1)"
  case "$desc" in
    ''|'One sentence saying what this does'*)
      warn "$file still has the template description — fill it in or no agent will trigger it" ;;
  esac
}

# --- commands ----------------------------------------------------------------

cmd_instructions() {
  local entry label dest file
  log "Linking instruction files"
  while IFS= read -r entry; do
    label="$(printf '%s' "$entry" | cut -d'|' -f1)"
    dest="$(printf '%s' "$entry" | cut -d'|' -f2)"
    file="$(printf '%s' "$entry" | cut -d'|' -f3)"
    [ -f "$AGENTS_DIR/$file" ] || { skip "$label — $file missing from the repo"; continue; }
    printf '\n\033[1m%s\033[0m  (%s)\n' "$label" "$file"
    link_into "$AGENTS_DIR/$file" "$dest"
  done < <(active_instructions)
}

cmd_skills() {
  local skills=() entry label dir name
  prune_orphans
  while IFS= read -r name; do skills+=("$name"); done < <(list_skills)

  if [ ${#skills[@]} -eq 0 ]; then
    log "No skills yet — create one with: ./sync.sh new <name>"
    return 0
  fi

  log "Linking ${#skills[@]} skill(s)"
  while IFS= read -r entry; do
    label="${entry%%|*}"
    dir="${entry##*|}"
    printf '\n\033[1m%s\033[0m  (%s)\n' "$label" "$(tilde "$dir")"
    [ -d "$dir" ] || run mkdir -p "$dir"
    for name in "${skills[@]}"; do
      link_into "$SKILLS_DIR/$name" "$dir/$name"
    done
  done < <(active_skill_targets)
}

cmd_sync() {
  cmd_instructions
  printf '\n'
  cmd_skills
  printf '\n'
  log "Done. Restart any running agent session to pick the changes up."
}

cmd_status() {
  local entry label dest file dir name src state

  printf '\033[1minstructions\033[0m\n'
  while IFS= read -r entry; do
    label="$(printf '%s' "$entry" | cut -d'|' -f1)"
    dest="$(printf '%s' "$entry" | cut -d'|' -f2)"
    file="$(printf '%s' "$entry" | cut -d'|' -f3)"
    if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$AGENTS_DIR/$file" ]; then
      ok "$label → $file"
    elif [ -e "$dest" ]; then skip "$label — $(tilde "$dest") exists but is not our symlink"
    else skip "$label — not linked"; fi
  done < <(active_instructions)

  printf '\n\033[1mskills\033[0m\n'
  list_skills | sed 's/^/  /' || true
  while IFS= read -r entry; do
    dir="${entry##*|}"
    [ -d "$dir" ] || continue
    while IFS= read -r name; do
      case "$(readlink "$name")" in "$SKILLS_DIR"/*) [ -e "$name" ] || skip "orphan: $(tilde "$name") — run ./sync.sh to clean";; esac
    done < <(find "$dir" -maxdepth 1 -type l 2>/dev/null)
  done < <(active_skill_targets)
  while IFS= read -r entry; do
    label="${entry%%|*}"; dir="${entry##*|}"
    printf '\n\033[1m%s\033[0m  (%s)\n' "$label" "$(tilde "$dir")"
    [ -d "$dir" ] || { skip "not created yet"; continue; }
    while IFS= read -r name; do
      src="$SKILLS_DIR/$name"
      if [ -L "$dir/$name" ] && [ "$(readlink "$dir/$name")" = "$src" ]; then state=linked
      elif [ -e "$dir/$name" ]; then state="conflict (not our symlink)"
      else state="missing"; fi
      case "$state" in linked) ok "$name";; *) skip "$name — $state";; esac
    done < <(list_skills)
  done < <(active_skill_targets)
}

cmd_edit() {
  local name="${1:-}" file ed
  if [ -z "$name" ]; then
    if command -v fzf >/dev/null 2>&1 && [ -t 0 ]; then
      name="$(list_skills | fzf --height 40% --reverse --prompt 'skill> ')" || return 0
    fi
    if [ -z "$name" ]; then
      warn "usage: ./sync.sh edit <skill-name>"
      list_skills | sed 's/^/  /'
      return 1
    fi
  fi
  name="$(basename "${name%/}")"
  file="$SKILLS_DIR/$name/SKILL.md"
  [ -f "$file" ] || die "skills/$name/SKILL.md does not exist — ./sync.sh new $name"
  ed="$(editor_cmd)"
  # shellcheck disable=SC2086
  $ed "$file"
  check_frontmatter "$file"
  log "Saved. It is a symlink, so every agent already sees it — restart the session to reload."
}

cmd_new() {
  local name="${1:-}"
  [ -n "$name" ] || die "usage: ./sync.sh new <skill-name>"
  [ -e "$SKILLS_DIR/$name" ] && die "$name already exists"
  cp -R "$SKILLS_DIR/.template" "$SKILLS_DIR/$name"
  sed -i '' "s/^name: .*/name: $name/" "$SKILLS_DIR/$name/SKILL.md"
  log "Created skills/$name/SKILL.md"
  [ -t 0 ] && cmd_edit "$name"
  cmd_skills
}

cmd_rm() {
  local name="${1:-}" entry dir dst
  [ -n "$name" ] || die "usage: ./sync.sh rm <skill-name>"
  name="$(basename "${name%/}")"
  [ -d "$SKILLS_DIR/$name" ] || die "skills/$name does not exist"
  log "Removing skill: $name"
  while IFS= read -r entry; do
    dir="${entry##*|}"
    dst="$dir/$name"
    if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$SKILLS_DIR/$name" ]; then
      run rm "$dst"; ok "unlinked $(tilde "$dst")"
    fi
  done < <(active_skill_targets)
  run rm -rf "$SKILLS_DIR/$name"
  ok "deleted skills/$name"
}

cmd_adopt() {
  local path="${1:-}" name
  [ -n "$path" ] || die "usage: ./sync.sh adopt <path-to-skill-dir>"
  path="${path%/}"
  [ -d "$path" ] || die "$path is not a directory"
  [ -L "$path" ] && die "$path is already a symlink"
  [ -f "$path/SKILL.md" ] || die "$path has no SKILL.md"
  name="$(basename "$path")"
  [ -e "$SKILLS_DIR/$name" ] && die "skills/$name already exists"
  mv "$path" "$SKILLS_DIR/$name"
  ln -s "$SKILLS_DIR/$name" "$path"
  log "Moved $name into the repo; $(tilde "$path") is now a symlink."
  cmd_skills
}

cmd_unlink() {
  local entry dest file dir name dst
  while IFS= read -r entry; do
    dest="$(printf '%s' "$entry" | cut -d'|' -f2)"
    file="$(printf '%s' "$entry" | cut -d'|' -f3)"
    if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$AGENTS_DIR/$file" ]; then
      run rm "$dest"; ok "$(tilde "$dest")"
    fi
  done < <(active_instructions)
  while IFS= read -r entry; do
    dir="${entry##*|}"
    [ -d "$dir" ] || continue
    while IFS= read -r name; do
      dst="$dir/$name"
      if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$SKILLS_DIR/$name" ]; then
        run rm "$dst"; ok "$(tilde "$dst")"
      fi
    done < <(list_skills)
  done < <(active_skill_targets)
  log "Unlinked. Nothing in ~/.config/agents was touched."
}

# --- dispatch ----------------------------------------------------------------
ARGS=()
for a in "$@"; do
  case "$a" in
    --dry-run|-n) DRY_RUN=1 ;;
    *) ARGS+=("$a") ;;
  esac
done
set -- "${ARGS[@]+"${ARGS[@]}"}"

case "${1:-sync}" in
  sync)         cmd_sync ;;
  instructions) cmd_instructions ;;
  skills)       cmd_skills ;;
  status)       cmd_status ;;
  edit)         shift; cmd_edit "$@" ;;
  new)          shift; cmd_new "$@" ;;
  rm|remove)    shift; cmd_rm "$@" ;;
  adopt)        shift; cmd_adopt "$@" ;;
  unlink)       cmd_unlink ;;
  -h|--help|help) sed -n '2,25p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//' ;;
  *) die "unknown command: $1 (try --help)" ;;
esac

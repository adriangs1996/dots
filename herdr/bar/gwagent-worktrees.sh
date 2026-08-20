#!/usr/bin/env bash
# Worktrees fullstack de gwagent: lista los worktrees existentes (.worktrees/)
# y permite abrirlos como workspace de herdr, crear uno nuevo con
# script/worktrees/worktree-create, o borrarlo con worktree-delete.
#   enter  → abrir/enfocar workspace de herdr sobre el worktree
#   ctrl-d → borrar el worktree (worktree-delete, con confirmación)
#   entrada "crear" → pide branch + repos y ejecuta worktree-create
# Pensado para un [[keys.command]] type = "pane" de herdr.
set -uo pipefail

GWAGENT="$HOME/sandbox/gwagent"
CREATE_ENTRY="➕ crear worktree nuevo…"

die() {
  echo "✗ $1" >&2
  read -rsn1 -p "pulsa una tecla para cerrar…" 2>/dev/null || sleep 3
  exit 1
}

pause() {
  read -rsn1 -p "pulsa una tecla para cerrar…" 2>/dev/null || sleep 3
}

# Abre (o enfoca, si ya existe por label) un workspace sobre un path.
open_workspace() {
  local label=$1 path=$2 ws
  ws=$(herdr workspace list 2>/dev/null |
    jq -r --arg l "$label" \
      '.result.workspaces[]? | select(.label == $l) | .workspace_id' |
    head -1)
  if [ -n "$ws" ]; then
    herdr workspace focus "$ws" >/dev/null || die "workspace focus falló"
  else
    herdr workspace create --cwd "$path" --label "$label" --focus >/dev/null ||
      die "workspace create falló"
  fi
}

[ -d "$GWAGENT" ] || die "no encuentro gwagent en $GWAGENT"

# Worktrees actuales: branch \t path (saltando el checkout principal)
worktrees=$(git -C "$GWAGENT" worktree list --porcelain |
  awk -v main="$GWAGENT" '
    /^worktree / { path = substr($0, 10) }
    /^branch /   { branch = substr($0, 8); sub("refs/heads/", "", branch)
                   if (path != main) printf "%s\t%s\n", branch, path }
  ')

out=$(printf '%s\n%s\n' "$CREATE_ENTRY" "$worktrees" | grep -v '^$' |
  fzf --delimiter=$'\t' --with-nth=1 \
    --expect=ctrl-d \
    --prompt=" worktrees gwagent > " \
    --header="enter: abrir workspace / crear · ctrl-d: borrar worktree · esc: cerrar" \
    --preview '[ -d {2} ] && git -C {2} log --oneline -5 2>/dev/null || echo "crear un worktree fullstack nuevo"' \
    --preview-window=right:50% \
    --height=100% --reverse) || exit 0

key=$(head -1 <<<"$out")
sel=$(tail -1 <<<"$out")

if [ "$sel" = "$CREATE_ENTRY" ]; then
  echo
  read -rp "nombre de la branch (p. ej. feature/booking-api): " branch
  [ -n "$branch" ] || die "sin branch, nada que crear"

  # Selección de repos a inicializar; esc/vacío usa el stack por defecto.
  repos=$(git config -f "$GWAGENT/.gitmodules" --get-regexp '\.path$' |
    awk '{n = split($2, a, "/"); print a[n]}' |
    fzf --multi \
      --prompt=" repos > " \
      --header="tab: marcar repos · enter: confirmar · esc/vacío: stack por defecto" \
      --height=100% --reverse) || repos=""

  echo
  if [ -n "$repos" ]; then
    "$GWAGENT/script/worktrees/worktree-create" "$branch" \
      --repos "$(paste -sd, - <<<"$repos")" || die "worktree-create falló"
  else
    "$GWAGENT/script/worktrees/worktree-create" "$branch" ||
      die "worktree-create falló"
  fi

  open_workspace "$branch" "$GWAGENT/.worktrees/$branch"
  exit 0
fi

branch=$(cut -f1 <<<"$sel")
path=$(cut -f2 <<<"$sel")

if [ "$key" = "ctrl-d" ]; then
  echo
  read -rp "¿borrar el worktree '$branch'? [y/N] " confirm
  [ "$confirm" = "y" ] || [ "$confirm" = "Y" ] || exit 0
  "$GWAGENT/script/worktrees/worktree-delete" "$branch" || {
    echo "(si es por merge check, repite con --force a mano)" >&2
    pause
    exit 1
  }
  echo "worktree '$branch' borrado."
  sleep 1.5
  exit 0
fi

open_workspace "$branch" "$path"

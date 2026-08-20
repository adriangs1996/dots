#!/usr/bin/env bash
# Picker de submódulos de gwagent: lista los submódulos con branch y estado
# (sucios primero), con preview de git status/log. Acciones:
#   enter  → tab nuevo en el workspace actual con cwd en el submódulo
#   ctrl-g → lazygit en el submódulo (en este mismo pane)
#   ctrl-a → tab nuevo con un claude arrancado en el submódulo
# Pensado para un [[keys.command]] type = "pane" de herdr.
set -uo pipefail

GWAGENT_MAIN="$HOME/sandbox/gwagent"

die() {
  echo "✗ $1" >&2
  read -rsn1 -p "pulsa una tecla para cerrar…" 2>/dev/null || sleep 3
  exit 1
}

# Si el pane activo está dentro de gwagent o de uno de sus worktrees
# (.worktrees/<branch>), opera sobre ese checkout; si no, sobre el principal.
root=""
d="${HERDR_ACTIVE_PANE_CWD:-$PWD}"
while [ "$d" != "/" ]; do
  if [ -f "$d/.gitmodules" ] && [ -d "$d/apps" ]; then
    root="$d"
    break
  fi
  d=$(dirname "$d")
done
[ -n "$root" ] || root="$GWAGENT_MAIN"
[ -d "$root/apps" ] || die "no encuentro gwagent en $root"
cd "$root" || die "no puedo entrar en $root"

# Construye las líneas: dirty_flag \t nombre \t branch \t estado \t path
lines=""
while IFS= read -r sub; do
  [ -e "$sub/.git" ] || continue # submódulo no inicializado en este checkout
  name=${sub##*/}
  branch=$(git -C "$sub" branch --show-current 2>/dev/null)
  [ -n "$branch" ] || branch="@$(git -C "$sub" rev-parse --short HEAD 2>/dev/null)"
  dirty=$(git -C "$sub" status --porcelain 2>/dev/null | wc -l | tr -d ' ')
  if [ "$dirty" -gt 0 ]; then
    lines+="0	$name	$branch	±$dirty	$sub"$'\n'
  else
    lines+="1	$name	$branch	✓	$sub"$'\n'
  fi
done < <(git config -f .gitmodules --get-regexp '\.path$' | awk '{print $2}')

[ -n "$lines" ] || die "no hay submódulos inicializados en $root"

out=$(sort -t$'\t' -k1,1 -k2,2 <<<"$lines" | grep -v '^$' |
  fzf --delimiter=$'\t' --with-nth=2,3,4 \
    --expect=ctrl-g,ctrl-a \
    --prompt=" gwagent > " \
    --header="enter: abrir tab · ctrl-g: lazygit · ctrl-a: claude · esc: cerrar" \
    --preview 'git -C {5} status -sb; echo; git -C {5} log --oneline -5' \
    --preview-window=right:55% \
    --height=100% --reverse) || exit 0

key=$(head -1 <<<"$out")
sel=$(tail -1 <<<"$out")
name=$(cut -f2 <<<"$sel")
path="$root/$(cut -f5 <<<"$sel")"

case "$key" in
ctrl-g)
  cd "$path" && exec lazygit
  ;;
ctrl-a)
  resp=$(herdr tab create --cwd "$path" --label "$name" --focus) ||
    die "herdr tab create falló"
  pane=$(jq -r '.result.root_pane.pane_id // empty' <<<"$resp")
  [ -n "$pane" ] || die "respuesta inesperada de herdr: $resp"
  herdr pane run "$pane" claude || die "no pude arrancar claude en $name"
  ;;
*)
  herdr tab create --cwd "$path" --label "$name" --focus >/dev/null ||
    die "herdr tab create falló"
  ;;
esac

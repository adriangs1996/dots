#!/usr/bin/env bash
# Review de PR dentro de herdr: elige una PR tuya con fzf, hace checkout en un
# git worktree (workspace nuevo agrupado con el repo padre) y lanza un agente
# claude revisándola. Pensado para un [[keys.command]] type = "pane" de herdr.
set -uo pipefail

# Raíces donde viven tus clones locales.
ROOTS=("$HOME/Projects" "$HOME/sandbox")

die() {
  echo "✗ $1" >&2
  read -rsn1 -p "pulsa una tecla para cerrar…" 2>/dev/null || sleep 3
  exit 1
}

prs=$(gh search prs --author @me --state open \
  --json number,repository,url,title 2>/dev/null) || prs="[]"

if [ "$(jq 'length' <<<"$prs" 2>/dev/null || echo 0)" -eq 0 ]; then
  echo " No tienes PRs abiertas 🎉"
  sleep 1.5
  exit 0
fi

sel=$(jq -r '.[] | "\(.repository.nameWithOwner)\t#\(.number)\t\(.title)"' <<<"$prs" |
  fzf --delimiter=$'\t' \
    --prompt=" review PR > " \
    --header="enter: worktree + agente de review · esc: cerrar" \
    --height=100% --reverse) || exit 0

repo=$(cut -f1 <<<"$sel")            # owner/name
number=$(cut -f2 <<<"$sel")
number=${number#\#}
title=$(cut -f3 <<<"$sel")
name=${repo#*/}

# Localiza el clone local cuyo origin apunte a $repo (prueba primero el
# directorio con el mismo nombre que el repo).
clone=""
for root in "${ROOTS[@]}"; do
  for cand in "$root/$name" "$root"/*/; do
    cand=${cand%/}
    [ -d "$cand/.git" ] || continue
    if git -C "$cand" remote get-url origin 2>/dev/null | grep -Fqi "$repo"; then
      clone=$cand
      break 2
    fi
  done
done
[ -n "$clone" ] || die "no encuentro un clone local de $repo en: ${ROOTS[*]}"

branch=$(gh pr view "$number" --repo "$repo" --json headRefName --jq .headRefName) ||
  die "no pude leer la PR #$number de $repo"

# Si ya hay un checkout de esa branch (worktree o el clone principal),
# reutilízalo; si no, fetch de la PR y worktree nuevo.
existing=$(herdr worktree list --cwd "$clone" --json 2>/dev/null |
  jq -r --arg b "$branch" '.result.worktrees[]? | select(.branch == $b) | .path' |
  head -1)

if [ -n "$existing" ]; then
  echo "reutilizando checkout existente: $existing"
  resp=$(herdr worktree open --cwd "$clone" --path "$existing" --focus --json) ||
    die "herdr worktree open falló"
else
  echo "fetch de la PR #$number ($branch)…"
  git -C "$clone" fetch origin "+refs/pull/$number/head:refs/heads/$branch" ||
    die "git fetch de la PR #$number falló"
  resp=$(herdr worktree create --cwd "$clone" --branch "$branch" \
    --label "$name#$number" --focus --json) ||
    die "herdr worktree create falló"
fi

ws=$(jq -r '.result.workspace.id // empty' <<<"$resp")
wt=$(jq -r '.result.worktree.path // empty' <<<"$resp")
[ -n "$ws" ] && [ -n "$wt" ] || die "respuesta inesperada de herdr: $resp"

herdr agent start "pr$number" --workspace "$ws" --cwd "$wt" --focus -- \
  claude "Revisa la PR #$number de $repo (\"$title\"). El código de la PR ya está checkouteado en este worktree. Usa 'gh pr view $number' y 'gh pr diff $number' para el contexto completo. Dame una revisión concreta: bugs, riesgos y sugerencias." ||
  echo "workspace listo en $wt (el agente no arrancó; ¿ya existe un agente 'pr$number'?)"

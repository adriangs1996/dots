#!/usr/bin/env bash
# Menú de PRs abiertas (sustituto del popup de sketchybar):
# lista las PRs propias y las que esperan tu review, y abre la seleccionada.
# Pensado para un [[keys.command]] type = "pane" de herdr.
set -uo pipefail

authored=$(gh search prs --author @me --state open \
  --json number,repository,url,title,author 2>/dev/null) || authored="[]"
# Una review puede seguir apareciendo como solicitada (por ejemplo, si la
# petición viene de un equipo) aunque ya la hayamos aprobado. Pedimos en una
# sola llamada la última opinión de cada reviewer y ocultamos únicamente las
# PRs cuya última review propia fue APPROVED. Si GraphQL falla, mantenemos las
# solicitudes visibles para no ocultar ninguna por error.
review_data=$(gh api graphql -f query='query {
  viewer { login }
  search(type: ISSUE, first: 100, query: "is:pr is:open review-requested:@me") {
    nodes {
      ... on PullRequest {
        number url title
        repository { name nameWithOwner }
        author { login }
        latestOpinionatedReviews(first: 100) {
          nodes { author { login } state }
        }
      }
    }
  }
}' 2>/dev/null) || review_data=""

if [ -n "$review_data" ]; then
  to_review=$(jq -c '
    .data.viewer.login as $login
    | [.data.search.nodes[]?
       | select(([.latestOpinionatedReviews.nodes[]?
                  | select(.author.login == $login) | .state] | first) != "APPROVED")
       | del(.latestOpinionatedReviews)]' <<<"$review_data") || to_review="[]"
else
  to_review=$(gh search prs --review-requested @me --state open \
    --json number,repository,url,title,author 2>/dev/null) || to_review="[]"
fi

prs=$(jq -cn --argjson authored "$authored" --argjson to_review "$to_review" \
  '$authored + $to_review | unique_by(.url)')

count=$(jq 'length' <<<"$prs" 2>/dev/null || echo 0)
if [ "$count" -eq 0 ]; then
  echo " No tienes PRs abiertas ni reviews pendientes 🎉"
  sleep 1.5
  exit 0
fi

url=$(jq -r '.[] | "\(.repository.name)#\(.number)\t@\(.author.login // "desconocido")\t\(.title)\t\(.url)"' <<<"$prs" |
  fzf --delimiter=$'\t' --with-nth=1,2,3 \
    --accept-nth=4 \
    --prompt=" PRs y reviews > " \
    --header="PR · autor · título  |  enter: abrir en navegador · esc: cerrar" \
    --height=100% --reverse) || exit 0

# Abre la PR con el navegador predeterminado de macOS.
if [[ "$url" == https://github.com/*/pull/* ]]; then
  if ! error=$(/usr/bin/open "$url" 2>&1); then
    printf 'No se pudo abrir la PR en el navegador:\n%s\n' "$error" >&2
    printf 'Pulsa Enter para cerrar…'
    read -r _
    exit 1
  fi
fi

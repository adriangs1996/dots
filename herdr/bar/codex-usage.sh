#!/usr/bin/env bash
# Cuotas de Codex para la tab bar de herdr. Usa la CLI oficial de CodexBar y
# mantiene el último resultado válido para que una consulta lenta no bloquee UI.
set -uo pipefail

GREEN="#a6e3a1" PEACH="#fab387" RED="#f38ba8" DIM="#6c7086"
CACHE_DIR="${XDG_CACHE_HOME:-$HOME/.cache}/herdr/usage"
CACHE="$CACHE_DIR/codex.json"
LOCK="$CACHE_DIR/codex.lock"
CODEXBAR="${CODEXBAR_BIN:-$(command -v codexbar 2>/dev/null || true)}"

mkdir -p "$CACHE_DIR"

acquire_lock() {
  local owner=""
  if mkdir "$LOCK" 2>/dev/null; then
    printf '%s\n' "$$" >"$LOCK/pid"
    return 0
  fi
  [ -f "$LOCK/pid" ] && owner=$(<"$LOCK/pid")
  if [ -n "$owner" ] && kill -0 "$owner" 2>/dev/null; then
    return 1
  fi
  # Recupera locks huérfanos tras un cierre abrupto de herdr.
  rm -f "$LOCK/pid"
  rmdir "$LOCK" 2>/dev/null || return 1
  mkdir "$LOCK" 2>/dev/null || return 1
  printf '%s\n' "$$" >"$LOCK/pid"
}

release_lock() {
  rm -f "$LOCK/pid"
  rmdir "$LOCK" 2>/dev/null || true
}

set_bar() {
  herdr bar set codex-usage --region left --order 50 --icon "󰚩" \
    --icon-fg "$2" --fg "$2" --text "$1" >/dev/null 2>&1 || true
}

render() {
  local file=$1 text max color
  jq -e 'if type == "array" then any(.[]; .provider == "codex" and .usage != null) else .usage != null end' \
    "$file" >/dev/null 2>&1 || return 1

  text=$(jq -r '
    (if type == "array" then ([.[] | select(.provider == "codex" and .usage != null)][0]) else . end)
    | .usage
    | [
        (.primary.usedPercent? | numbers | "5h:\(. | round)%"),
        (.secondary.usedPercent? | numbers | "7d:\(. | round)%")
      ]
    | join(" ")
  ' "$file") || return 1
  [ -n "$text" ] || return 1

  max=$(jq -r '
    (if type == "array" then ([.[] | select(.provider == "codex" and .usage != null)][0]) else . end)
    | .usage
    | [.primary.usedPercent?, .secondary.usedPercent?]
    | map(select(type == "number")) | max // 0 | floor
  ' "$file")
  color="$GREEN"
  [ "$max" -ge 50 ] && color="$PEACH"
  [ "$max" -ge 80 ] && color="$RED"
  set_bar "CX $text" "$color"
}

# Pinta el cache inmediatamente; la red se actualiza después.
if [ -s "$CACHE" ]; then
  render "$CACHE" || set_bar "CX ?" "$DIM"
else
  set_bar "CX …" "$DIM"
fi

[ -n "$CODEXBAR" ] || { set_bar "CX CLI?" "$DIM"; exit 0; }
acquire_lock || exit 0
trap release_lock EXIT

tmp=$(mktemp "$CACHE_DIR/codex.XXXXXX")
watchdog=""
"$CODEXBAR" --provider codex --format json >"$tmp" 2>/dev/null &
pid=$!
( sleep 20; kill "$pid" 2>/dev/null || true ) &
watchdog=$!
wait "$pid" 2>/dev/null
rc=$?
kill "$watchdog" 2>/dev/null || true
wait "$watchdog" 2>/dev/null || true

if [ "$rc" -eq 0 ] && render "$tmp"; then
  mv "$tmp" "$CACHE"
else
  rm -f "$tmp"
  [ -s "$CACHE" ] || set_bar "CX ?" "$DIM"
fi

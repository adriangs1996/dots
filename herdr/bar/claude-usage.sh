#!/usr/bin/env bash
# Cuotas de Claude Code para la tab bar de herdr. Consulta el mismo endpoint
# OAuth que CodexBar y reutiliza las credenciales de Claude Code en Keychain.
set -uo pipefail

GREEN="#a6e3a1" PEACH="#fab387" RED="#f38ba8" DIM="#6c7086"
CACHE_DIR="${XDG_CACHE_HOME:-$HOME/.cache}/herdr/usage"
CACHE="$CACHE_DIR/claude.json"
CLAUDE_CACHE="$HOME/.claude/statusline-usage-cache.json"
LOCK="$CACHE_DIR/claude.lock"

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
  herdr bar set claude-usage --region left --order 60 --icon "󰚩" \
    --icon-fg "$2" --fg "$2" --text "$1" >/dev/null 2>&1 || true
}

render() {
  local file=$1 text max color
  jq -e '.five_hour.utilization != null or .seven_day.utilization != null or (.limits | type == "array")' \
    "$file" >/dev/null 2>&1 || return 1
  text=$(jq -r '
    ([
      (.five_hour.utilization? | numbers | "5h:\(. | round)%"),
      (.seven_day.utilization? | numbers | "7d:\(. | round)%")
    ] + [
      .limits[]?
      | select(.kind == "weekly_scoped" and .percent != null)
      | "\((.scope.model.display_name // "M")[0:1]):\(.percent | round)%"
    ]) | unique | join(" ")
  ' "$file") || return 1
  [ -n "$text" ] || return 1
  max=$(jq -r '
    ([.five_hour.utilization?, .seven_day.utilization?]
      + [.limits[]? | select(.kind == "weekly_scoped") | .percent?])
    | map(select(type == "number")) | max // 0 | floor
  ' "$file")
  color="$GREEN"
  [ "$max" -ge 50 ] && color="$PEACH"
  [ "$max" -ge 80 ] && color="$RED"
  set_bar "CL $text" "$color"
}

if [ -s "$CACHE" ]; then
  render "$CACHE" || set_bar "CL ?" "$DIM"
elif [ -s "$CLAUDE_CACHE" ]; then
  render "$CLAUDE_CACHE" || set_bar "CL …" "$DIM"
else
  set_bar "CL …" "$DIM"
fi

acquire_lock || exit 0
trap release_lock EXIT

token=$(security find-generic-password -s "Claude Code-credentials" -w 2>/dev/null \
  | jq -r '.claudeAiOauth.accessToken // empty' 2>/dev/null) || token=""
[ -n "$token" ] || { [ -s "$CACHE" ] || set_bar "CL auth?" "$DIM"; exit 0; }

version=$(claude --version 2>/dev/null | awk '{print $1}' || true)
version=${version:-2.0.0}
tmp=$(mktemp "$CACHE_DIR/claude.XXXXXX")
# El token viaja por stdin/config, no como argumento visible en `ps`.
if curl -fsS --max-time 8 "https://api.anthropic.com/api/oauth/usage" \
  --config - -o "$tmp" 2>/dev/null <<EOF
header = "Authorization: Bearer $token"
header = "anthropic-beta: oauth-2025-04-20"
header = "User-Agent: claude-code/$version"
EOF
then
  if ! render "$tmp"; then
    rm -f "$tmp"
    [ -s "$CACHE" ] || [ -s "$CLAUDE_CACHE" ] || set_bar "CL ?" "$DIM"
    exit 0
  fi
  mv "$tmp" "$CACHE"
else
  rm -f "$tmp"
  [ -s "$CACHE" ] || [ -s "$CLAUDE_CACHE" ] || set_bar "CL ?" "$DIM"
fi

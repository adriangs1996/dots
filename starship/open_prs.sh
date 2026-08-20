#!/usr/bin/env bash
# Cached open PR count for starship prompt
# Refreshes every 5 minutes to avoid gh API calls on every render

CACHE_FILE="${TMPDIR:-/tmp}/starship_open_prs_$(id -u)"
CACHE_TTL=300 # 5 minutes in seconds

now=$(date +%s)

if [[ -f "$CACHE_FILE" ]]; then
  cached_time=$(head -1 "$CACHE_FILE")
  age=$(( now - cached_time ))
  if (( age < CACHE_TTL )); then
    tail -1 "$CACHE_FILE"
    exit 0
  fi
fi

# Cache miss or expired — fetch in background if stale cache exists
if [[ -f "$CACHE_FILE" ]]; then
  # Serve stale value immediately, refresh in background
  tail -1 "$CACHE_FILE"
  (
    count=$(gh pr list --author @me --state open --json number --jq 'length' 2>/dev/null || echo 0)
    printf '%s\n%s\n' "$(date +%s)" "$count" > "$CACHE_FILE"
  ) &
  disown
else
  # First run — no cache at all, must fetch synchronously
  count=$(gh pr list --author @me --state open --json number --jq 'length' 2>/dev/null || echo 0)
  printf '%s\n%s\n' "$now" "$count" > "$CACHE_FILE"
  echo "$count"
fi

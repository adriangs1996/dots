#!/usr/bin/env bash

# Build Adrian's Herdr checkout and link the local plugins used by these
# dotfiles. Repository URLs are intentionally opt-in until the development
# branches have a durable remote.

set -euo pipefail

log()  { printf '\033[1;34m==>\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33m!!\033[0m %s\n' "$*"; }

HERDR_SOURCE_DIR="${HERDR_SOURCE_DIR:-$HOME/sandbox/herdr}"
HERDR_REVIEWR_DIR="${HERDR_REVIEWR_DIR:-$HOME/sandbox/herdr-reviewr}"
HERDR_SPLITS_DIR="${HERDR_SPLITS_DIR:-$HOME/sandbox/herdr-splits.nvim}"
HERDR_INSTALL_PATH="${HERDR_INSTALL_PATH:-$HOME/.local/bin/herdr}"
export HERDR_INSTALL_PATH HERDR_SPLITS_DIR

add_rustup_to_path() {
  command -v rustup >/dev/null 2>&1 && return
  command -v brew >/dev/null 2>&1 || return

  local rustup_prefix
  rustup_prefix="$(brew --prefix rustup 2>/dev/null || true)"
  if [ -n "$rustup_prefix" ] && [ -d "$rustup_prefix/bin" ]; then
    PATH="$rustup_prefix/bin:$PATH"
    export PATH
  fi
}

ensure_checkout() {
  local name=$1 checkout_dir=$2 repo_url=$3 repo_ref=$4

  if git -C "$checkout_dir" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    return 0
  fi
  if [ -e "$checkout_dir" ]; then
    warn "$name path exists but is not a git checkout: $checkout_dir"
    return 1
  fi
  if [ -z "$repo_url" ]; then
    warn "$name checkout not found at $checkout_dir"
    warn "Set its repository URL in the matching *_REPO_URL variable once the branch is published."
    return 1
  fi

  log "Cloning $name into $checkout_dir..."
  mkdir -p "$(dirname "$checkout_dir")"
  git clone "$repo_url" "$checkout_dir"
  if [ -n "$repo_ref" ]; then
    git -C "$checkout_dir" checkout "$repo_ref"
  fi
}

add_rustup_to_path

if ! ensure_checkout \
  "Herdr" \
  "$HERDR_SOURCE_DIR" \
  "${HERDR_REPO_URL:-}" \
  "${HERDR_REPO_REF:-}"; then
  warn "Skipping Herdr and local plugin installation. No global Herdr release will be installed."
  exit 0
fi

if [ ! -x "$HERDR_SOURCE_DIR/scripts/install_local_build.sh" ]; then
  warn "Herdr checkout has no executable scripts/install_local_build.sh: $HERDR_SOURCE_DIR"
  exit 1
fi

log "Building and installing the local Herdr checkout..."
"$HERDR_SOURCE_DIR/scripts/install_local_build.sh"

if [ ! -x "$HERDR_INSTALL_PATH" ]; then
  warn "Herdr build did not install an executable at $HERDR_INSTALL_PATH"
  exit 1
fi

if ensure_checkout \
  "reviewr" \
  "$HERDR_REVIEWR_DIR" \
  "${HERDR_REVIEWR_REPO_URL:-}" \
  "${HERDR_REVIEWR_REPO_REF:-}"; then
  log "Building and linking the local reviewr checkout..."
  (cd "$HERDR_REVIEWR_DIR" && just install)
  "$HERDR_INSTALL_PATH" plugin link "$HERDR_REVIEWR_DIR"
else
  warn "Skipping reviewr to avoid replacing the local Vesper branch with its upstream release."
fi

if ensure_checkout \
  "herdr-splits.nvim" \
  "$HERDR_SPLITS_DIR" \
  "${HERDR_SPLITS_REPO_URL:-}" \
  "${HERDR_SPLITS_REPO_REF:-}"; then
  log "Linking herdr-splits.nvim from its local development checkout..."
  "$HERDR_INSTALL_PATH" plugin link "$HERDR_SPLITS_DIR"
else
  warn "Skipping herdr-splits.nvim to avoid overwriting unpublished navigation changes."
fi

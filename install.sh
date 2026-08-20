#!/usr/bin/env bash
#
# Bootstrap these dotfiles on a fresh macOS machine.
#
# Usage:
#   git clone https://github.com/adriangs1996/dots.git ~/.config && ~/.config/install.sh
# or, if ~/.config already has content, just run:
#   curl -fsSL https://raw.githubusercontent.com/adriangs1996/dots/master/install.sh | bash
#
# The script is idempotent: safe to re-run at any time.

set -euo pipefail

REPO_URL="https://github.com/adriangs1996/dots.git"
CONFIG_DIR="$HOME/.config"
BACKUP_DIR="$HOME/.config-backup-$(date +%Y%m%d%H%M%S)"

log()  { printf '\033[1;34m==>\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33m!!\033[0m %s\n' "$*"; }

# --- 0. sanity -------------------------------------------------------------
if [ "$(uname -s)" != "Darwin" ]; then
  warn "These dotfiles target macOS. Aborting."
  exit 1
fi

if ! command -v git >/dev/null 2>&1; then
  log "Installing Xcode Command Line Tools (needed for git)..."
  xcode-select --install
  warn "Re-run this script once the Command Line Tools finish installing."
  exit 1
fi

# --- 1. Homebrew -----------------------------------------------------------
if ! command -v brew >/dev/null 2>&1; then
  log "Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
# Make brew available in this shell (Apple Silicon and Intel paths)
if [ -x /opt/homebrew/bin/brew ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [ -x /usr/local/bin/brew ]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

# --- 2. get the repo into ~/.config ----------------------------------------
if git -C "$CONFIG_DIR" rev-parse --is-inside-work-tree >/dev/null 2>&1 &&
   git -C "$CONFIG_DIR" remote get-url origin 2>/dev/null | grep -q 'dots'; then
  log "Dotfiles repo already present in ~/.config — pulling latest..."
  git -C "$CONFIG_DIR" pull --ff-only || warn "Could not fast-forward; resolve manually."
else
  log "Cloning dotfiles into ~/.config..."
  mkdir -p "$CONFIG_DIR"
  tmp="$(mktemp -d)"
  git clone --no-checkout "$REPO_URL" "$tmp/dots"
  mv "$tmp/dots/.git" "$CONFIG_DIR/.git"
  rm -rf "$tmp"

  # Back up any existing files that the checkout would overwrite
  cd "$CONFIG_DIR"
  while IFS= read -r f; do
    if [ -e "$f" ] || [ -L "$f" ]; then
      mkdir -p "$BACKUP_DIR/$(dirname "$f")"
      mv "$f" "$BACKUP_DIR/$f"
    fi
  done < <(git ls-files)
  [ -d "$BACKUP_DIR" ] && log "Existing files backed up to $BACKUP_DIR"

  git checkout .
  log "Dotfiles checked out into ~/.config"
fi

cd "$CONFIG_DIR"

# --- 3. packages -----------------------------------------------------------
log "Installing packages from Brewfile (this can take a while)..."
brew bundle --file "$CONFIG_DIR/Brewfile"

# Homebrew installs rustup keg-only, so expose its cargo/rustup proxies to the
# local Herdr build without forcing a global shell configuration change.
RUSTUP_PREFIX="$(brew --prefix rustup 2>/dev/null || true)"
if [ -n "$RUSTUP_PREFIX" ] && [ -d "$RUSTUP_PREFIX/bin" ]; then
  export PATH="$RUSTUP_PREFIX/bin:$PATH"
fi

if ! gh extension list 2>/dev/null | grep -q '^gh dash[[:space:]]'; then
  log "Installing gh-dash..."
  gh extension install dlvhdr/gh-dash || warn "gh-dash installation failed; run 'gh extension install dlvhdr/gh-dash'."
fi

# --- 4. fonts bundled in the repo -------------------------------------------
if [ -f "$CONFIG_DIR/sketchybar/sketchybar-app-font.ttf" ]; then
  log "Installing sketchybar-app-font..."
  mkdir -p "$HOME/Library/Fonts"
  cp -f "$CONFIG_DIR/sketchybar/sketchybar-app-font.ttf" "$HOME/Library/Fonts/"
fi

# --- 5. tmux plugin manager -------------------------------------------------
if [ ! -d "$CONFIG_DIR/tmux/plugins/tpm" ]; then
  log "Installing tpm (tmux plugin manager)..."
  git clone --depth 1 https://github.com/tmux-plugins/tpm "$CONFIG_DIR/tmux/plugins/tpm"
fi
log "Installing tmux plugins..."
"$CONFIG_DIR/tmux/plugins/tpm/bin/install_plugins" || warn "tmux plugin install failed; run <prefix>+I inside tmux."

# --- 6. zsh ------------------------------------------------------------------
# oh-my-zsh + the custom plugins the config uses
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  log "Installing oh-my-zsh..."
  RUNZSH=no KEEP_ZSHRC=yes sh -c \
    "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
for plugin in zsh-users/zsh-autosuggestions zsh-users/zsh-syntax-highlighting jeffreytse/zsh-vi-mode; do
  dest="$ZSH_CUSTOM/plugins/$(basename "$plugin")"
  [ -d "$dest" ] || git clone --depth 1 "https://github.com/$plugin" "$dest"
done

# ~/.zshrc is a stub pointing at the tracked config
ZSHRC="$HOME/.zshrc"
if ! grep -qF '.config/zsh/zshrc' "$ZSHRC" 2>/dev/null; then
  [ -f "$ZSHRC" ] && cp "$ZSHRC" "$ZSHRC.pre-dotfiles" && log "Existing .zshrc backed up to ~/.zshrc.pre-dotfiles"
  printf '# Managed by dotfiles (~/.config/zsh/zshrc). Machine-local additions go below.\nsource "$HOME/.config/zsh/zshrc"\n' > "$ZSHRC"
  log "~/.zshrc now sources ~/.config/zsh/zshrc"
fi

# per-machine secrets file (never tracked)
if [ ! -f "$CONFIG_DIR/zsh/secrets.zsh" ]; then
  cp "$CONFIG_DIR/zsh/secrets.zsh.example" "$CONFIG_DIR/zsh/secrets.zsh"
  chmod 600 "$CONFIG_DIR/zsh/secrets.zsh"
  warn "Fill in your API keys in ~/.config/zsh/secrets.zsh"
fi

# --- 7. bat custom themes ----------------------------------------------------
if command -v bat >/dev/null 2>&1; then
  bat cache --build >/dev/null && log "bat themes rebuilt."
fi

# --- 8. local Herdr development build ----------------------------------------
# Uses Adrian's source checkouts. It never falls back to the global release.
log "Installing Herdr and its plugins from local development checkouts..."
"$CONFIG_DIR/herdr/install-local.sh" || warn "Local Herdr installation failed; run ~/.config/herdr/install-local.sh by hand."

# --- 9. coding agents --------------------------------------------------------
# Symlinks ~/.config/agents (personal AGENTS.md/CLAUDE.md + shared skills) into
# every coding agent installed on this machine. Idempotent.
log "Linking agent instructions and skills..."
"$CONFIG_DIR/agents/sync.sh" || warn "Agent linking failed; run ~/.config/agents/sync.sh by hand."

# --- 10. services -------------------------------------------------------------
log "Starting sketchybar and borders services..."
brew services start sketchybar >/dev/null 2>&1 || true
brew services start felixkratz/formulae/borders >/dev/null 2>&1 || true

# aerospace starts at login via its own config (start-at-login = true);
# launch it once now if it is not running.
if ! pgrep -x AeroSpace >/dev/null 2>&1; then
  open -a AeroSpace 2>/dev/null || warn "Launch AeroSpace manually the first time (it needs Accessibility permissions)."
fi

# --- done ---------------------------------------------------------------------
cat <<'EOF'

Done! Manual steps that macOS does not allow scripting:
  1. AeroSpace + borders: grant Accessibility permission (System Settings → Privacy & Security).
  2. gh auth login             # sketchybar PR/notification widgets need it
  3. Publish or provide repository URLs for any local Herdr branches missing from ~/sandbox.
  4. Restart the terminal (or: source ~/.zshrc) to get the starship prompt.
  5. Open neovim — lazy.nvim will bootstrap and install all plugins from lazy-lock.json.
EOF

# ══════════════════════════════════════════════════════════════════════════════
# Kanagawa Dragon - Zsh Syntax Highlighting
# Based on rebelot/kanagawa.nvim
# A dark, earthy palette inspired by traditional Japanese colors.
# ══════════════════════════════════════════════════════════════════════════════
#
# Installation:
#   1. Make sure zsh-syntax-highlighting is installed
#   2. Source this file AFTER sourcing zsh-syntax-highlighting in your .zshrc:
#
#      source /path/to/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
#      source /path/to/aurora-depths-theme/zsh/nord.zsh
#
# Color Palette Reference (Kanagawa Dragon):
# ──────────────────────────────────────────────────────────────────────────────
#   dragonBlack0: #0d0c0c  (deep background)
#   dragonBlack3: #181616  (base background)
#   dragonBlack4: #282727  (surface)
#   dragonBlack6: #625e5a  (muted)
#   dragonWhite:  #c5c9c5  (foreground)
#   dragonGray3:  #7a8382  (comments)
#   dragonBlue2:  #8ba4b0  (blue)
#   dragonAqua:   #8ea4a2  (aqua)
#   dragonTeal:   #949fb5  (teal)
#   dragonGreen:  #87a987  (green)
#   dragonYellow: #c4b28a  (yellow)
#   dragonOrange: #b6927b  (orange)
#   dragonRed:    #c4746e  (red)
#   dragonPink:   #a292a3  (pink)
# ══════════════════════════════════════════════════════════════════════════════

# Check if ZSH_HIGHLIGHT_STYLES is available (zsh-syntax-highlighting loaded)
if (( ${+ZSH_HIGHLIGHT_STYLES} )); then

    # ══════════════════════════════════════════════════════════════════════════
    # Commands & Executables
    # ══════════════════════════════════════════════════════════════════════════

    # Valid commands - dragonBlue2
    ZSH_HIGHLIGHT_STYLES[command]='fg=#8ba4b0'
    ZSH_HIGHLIGHT_STYLES[builtin]='fg=#8ba4b0'
    ZSH_HIGHLIGHT_STYLES[alias]='fg=#8ba4b0'
    ZSH_HIGHLIGHT_STYLES[function]='fg=#8ba4b0'
    ZSH_HIGHLIGHT_STYLES[precommand]='fg=#8ba4b0,underline'
    ZSH_HIGHLIGHT_STYLES[hashed-command]='fg=#8ba4b0'

    # Command substitution - dragonAqua / dragonTeal
    ZSH_HIGHLIGHT_STYLES[command-substitution]='fg=#8ea4a2'
    ZSH_HIGHLIGHT_STYLES[command-substitution-unquoted]='fg=#8ea4a2'
    ZSH_HIGHLIGHT_STYLES[command-substitution-delimiter]='fg=#949fb5'
    ZSH_HIGHLIGHT_STYLES[command-substitution-delimiter-unquoted]='fg=#949fb5'

    # ══════════════════════════════════════════════════════════════════════════
    # Arguments & Options
    # ══════════════════════════════════════════════════════════════════════════

    # Arguments and options - dragonAqua
    ZSH_HIGHLIGHT_STYLES[single-hyphen-option]='fg=#8ea4a2'
    ZSH_HIGHLIGHT_STYLES[double-hyphen-option]='fg=#8ea4a2'

    # ══════════════════════════════════════════════════════════════════════════
    # Paths & Files
    # ══════════════════════════════════════════════════════════════════════════

    # Valid paths - dragonGreen
    ZSH_HIGHLIGHT_STYLES[path]='fg=#87a987,underline'
    ZSH_HIGHLIGHT_STYLES[path_pathseparator]='fg=#87a987'
    ZSH_HIGHLIGHT_STYLES[path_prefix]='fg=#87a987,underline'
    ZSH_HIGHLIGHT_STYLES[path_prefix_pathseparator]='fg=#87a987'
    ZSH_HIGHLIGHT_STYLES[autodirectory]='fg=#87a987,underline'

    # ══════════════════════════════════════════════════════════════════════════
    # Strings & Quotes
    # ══════════════════════════════════════════════════════════════════════════

    # Strings - dragonGreen
    ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#87a987'
    ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#87a987'
    ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument]='fg=#87a987'
    ZSH_HIGHLIGHT_STYLES[back-quoted-argument]='fg=#87a987'
    ZSH_HIGHLIGHT_STYLES[back-quoted-argument-unclosed]='fg=#c4746e'
    ZSH_HIGHLIGHT_STYLES[single-quoted-argument-unclosed]='fg=#c4746e'
    ZSH_HIGHLIGHT_STYLES[double-quoted-argument-unclosed]='fg=#c4746e'
    ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument-unclosed]='fg=#c4746e'

    # Here documents - dragonPink
    ZSH_HIGHLIGHT_STYLES[rc-quote]='fg=#a292a3'

    # ══════════════════════════════════════════════════════════════════════════
    # Variables & Parameters
    # ══════════════════════════════════════════════════════════════════════════

    # Variables - dragonYellow / dragonWhite
    ZSH_HIGHLIGHT_STYLES[dollar-double-quoted-argument]='fg=#c4b28a'
    ZSH_HIGHLIGHT_STYLES[assign]='fg=#c5c9c5'
    ZSH_HIGHLIGHT_STYLES[named-fd]='fg=#c5c9c5'
    ZSH_HIGHLIGHT_STYLES[numeric-fd]='fg=#c5c9c5'

    # ══════════════════════════════════════════════════════════════════════════
    # Reserved Words & Keywords
    # ══════════════════════════════════════════════════════════════════════════

    # Reserved words (if, then, else, fi, for, while, etc.) - dragonPink
    ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=#a292a3'

    # ══════════════════════════════════════════════════════════════════════════
    # Globbing & Patterns
    # ══════════════════════════════════════════════════════════════════════════

    # Globbing - dragonYellow
    ZSH_HIGHLIGHT_STYLES[globbing]='fg=#c4b28a'
    ZSH_HIGHLIGHT_STYLES[history-expansion]='fg=#c4b28a'

    # ══════════════════════════════════════════════════════════════════════════
    # Operators & Separators
    # ══════════════════════════════════════════════════════════════════════════

    # Operators and redirections - dragonPink / dragonAqua
    ZSH_HIGHLIGHT_STYLES[commandseparator]='fg=#a292a3'
    ZSH_HIGHLIGHT_STYLES[redirection]='fg=#8ea4a2'
    ZSH_HIGHLIGHT_STYLES[arg0]='fg=#8ba4b0'

    # ══════════════════════════════════════════════════════════════════════════
    # Comments
    # ══════════════════════════════════════════════════════════════════════════

    # Comments - dragonGray3
    ZSH_HIGHLIGHT_STYLES[comment]='fg=#7a8382,italic'

    # ══════════════════════════════════════════════════════════════════════════
    # Errors & Unknown
    # ══════════════════════════════════════════════════════════════════════════

    # Unknown/invalid - dragonRed
    ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#c4746e'

    # ══════════════════════════════════════════════════════════════════════════
    # Default & Misc
    # ══════════════════════════════════════════════════════════════════════════

    # Default text - dragonWhite
    ZSH_HIGHLIGHT_STYLES[default]='fg=#c5c9c5'

    # Suffix aliases
    ZSH_HIGHLIGHT_STYLES[suffix-alias]='fg=#8ba4b0,underline'
    ZSH_HIGHLIGHT_STYLES[global-alias]='fg=#8ba4b0'

fi

# ══════════════════════════════════════════════════════════════════════════════
# Zsh Autosuggestions (if installed)
# ══════════════════════════════════════════════════════════════════════════════

if (( ${+ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE} )) || [[ -n "$ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE" ]] || true; then
    # Autosuggestions - dragonGray3 (muted)
    ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#7a8382'
fi

# ══════════════════════════════════════════════════════════════════════════════
# LS_COLORS / EZA_COLORS (directory listing colors)
# ══════════════════════════════════════════════════════════════════════════════

# Kanagawa Dragon RGB references:
# dragonBlue2=#8ba4b0 (139,164,176) dragonAqua=#8ea4a2 (142,164,162) dragonTeal=#949fb5 (148,159,181)
# dragonGreen=#87a987 (135,169,135) dragonYellow=#c4b28a (196,178,138) dragonOrange=#b6927b (182,146,123)
# dragonRed=#c4746e (196,116,110) dragonPink=#a292a3 (162,146,163)
export LS_COLORS="di=38;2;139;164;176:ln=38;2;142;164;162:so=38;2;148;159;181:pi=38;2;196;178;138:ex=38;2;135;169;135:bd=38;2;182;146;123:cd=38;2;182;146;123:su=38;2;196;116;110:sg=38;2;196;116;110:tw=38;2;139;164;176:ow=38;2;139;164;176:*.tar=38;2;182;146;123:*.zip=38;2;182;146;123:*.gz=38;2;182;146;123:*.bz2=38;2;182;146;123:*.xz=38;2;182;146;123:*.7z=38;2;182;146;123:*.rar=38;2;182;146;123"

# EZA colors (modern ls replacement)
export EZA_COLORS="di=38;2;139;164;176:ln=38;2;142;164;162:so=38;2;148;159;181:pi=38;2;196;178;138:ex=38;2;135;169;135:bd=38;2;182;146;123:cd=38;2;182;146;123:ur=38;2;135;169;135:uw=38;2;196;178;138:ux=38;2;196;116;110:ue=38;2;196;116;110:gr=38;2;135;169;135:gw=38;2;196;178;138:gx=38;2;196;116;110:tr=38;2;135;169;135:tw=38;2;196;178;138:tx=38;2;196;116;110:sn=38;2;148;159;181:sb=38;2;182;146;123:da=38;2;148;159;181:uu=38;2;139;164;176:un=38;2;162;146;163:gu=38;2;162;146;163:gn=38;2;162;146;163"

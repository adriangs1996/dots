# ══════════════════════════════════════════════════════════════════════════════
# Pierre Dark - Zsh Color Scheme
# Based on pierrecomputer/theme
# A sharp blue-accented palette over a deep neutral interface.
# ══════════════════════════════════════════════════════════════════════════════
#
# Source this file after zsh-syntax-highlighting is loaded.

# Palette reference:
#   bg:       #0a0a0a
#   surface:  #1d1d1d
#   fg:       #fafafa
#   muted:    #737373
#   blue:     #009fff
#   cyan:     #08c0ef
#   green:    #07c480
#   yellow:   #ffca00
#   orange:   #ffa359
#   red:      #ff2e3f
#   magenta:  #e130ac
#   purple:   #9d6afb

# zsh-syntax-highlighting
if (( ${+ZSH_HIGHLIGHT_STYLES} )); then
    # Commands and executables
    ZSH_HIGHLIGHT_STYLES[command]='fg=#009fff'
    ZSH_HIGHLIGHT_STYLES[builtin]='fg=#009fff'
    ZSH_HIGHLIGHT_STYLES[alias]='fg=#009fff'
    ZSH_HIGHLIGHT_STYLES[function]='fg=#009fff'
    ZSH_HIGHLIGHT_STYLES[precommand]='fg=#009fff,underline'
    ZSH_HIGHLIGHT_STYLES[hashed-command]='fg=#009fff'

    # Command substitutions
    ZSH_HIGHLIGHT_STYLES[command-substitution]='fg=#08c0ef'
    ZSH_HIGHLIGHT_STYLES[command-substitution-unquoted]='fg=#08c0ef'
    ZSH_HIGHLIGHT_STYLES[command-substitution-delimiter]='fg=#9d6afb'
    ZSH_HIGHLIGHT_STYLES[command-substitution-delimiter-unquoted]='fg=#9d6afb'

    # Arguments and options
    ZSH_HIGHLIGHT_STYLES[single-hyphen-option]='fg=#68cdf2'
    ZSH_HIGHLIGHT_STYLES[double-hyphen-option]='fg=#68cdf2'

    # Paths and files
    ZSH_HIGHLIGHT_STYLES[path]='fg=#07c480,underline'
    ZSH_HIGHLIGHT_STYLES[path_pathseparator]='fg=#07c480'
    ZSH_HIGHLIGHT_STYLES[path_prefix]='fg=#07c480,underline'
    ZSH_HIGHLIGHT_STYLES[path_prefix_pathseparator]='fg=#07c480'
    ZSH_HIGHLIGHT_STYLES[autodirectory]='fg=#07c480,underline'

    # Strings and quotes
    ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#5ecc71'
    ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#5ecc71'
    ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument]='fg=#5ecc71'
    ZSH_HIGHLIGHT_STYLES[back-quoted-argument]='fg=#5ecc71'
    ZSH_HIGHLIGHT_STYLES[back-quoted-argument-unclosed]='fg=#ff2e3f'
    ZSH_HIGHLIGHT_STYLES[single-quoted-argument-unclosed]='fg=#ff2e3f'
    ZSH_HIGHLIGHT_STYLES[double-quoted-argument-unclosed]='fg=#ff2e3f'
    ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument-unclosed]='fg=#ff2e3f'
    ZSH_HIGHLIGHT_STYLES[rc-quote]='fg=#e130ac'

    # Variables and file descriptors
    ZSH_HIGHLIGHT_STYLES[dollar-double-quoted-argument]='fg=#ffa359'
    ZSH_HIGHLIGHT_STYLES[assign]='fg=#fafafa'
    ZSH_HIGHLIGHT_STYLES[named-fd]='fg=#fafafa'
    ZSH_HIGHLIGHT_STYLES[numeric-fd]='fg=#fafafa'

    # Shell language
    ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=#ff678d'
    ZSH_HIGHLIGHT_STYLES[globbing]='fg=#ffca00'
    ZSH_HIGHLIGHT_STYLES[history-expansion]='fg=#ffca00'
    ZSH_HIGHLIGHT_STYLES[commandseparator]='fg=#9d6afb'
    ZSH_HIGHLIGHT_STYLES[redirection]='fg=#08c0ef'
    ZSH_HIGHLIGHT_STYLES[arg0]='fg=#009fff'

    # Comments and errors
    ZSH_HIGHLIGHT_STYLES[comment]='fg=#737373,italic'
    ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#ff2e3f'

    # Defaults and aliases
    ZSH_HIGHLIGHT_STYLES[default]='fg=#fafafa'
    ZSH_HIGHLIGHT_STYLES[suffix-alias]='fg=#009fff,underline'
    ZSH_HIGHLIGHT_STYLES[global-alias]='fg=#009fff'
fi

# zsh-autosuggestions
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#737373'

# Directory listing colors
export LS_COLORS="di=38;2;0;159;255:ln=38;2;8;192;239:so=38;2;104;205;242:pi=38;2;255;202;0:ex=38;2;7;196;128:bd=38;2;255;163;89:cd=38;2;255;163;89:su=38;2;255;46;63:sg=38;2;255;46;63:tw=38;2;0;159;255:ow=38;2;0;159;255:*.tar=38;2;255;163;89:*.zip=38;2;255;163;89:*.gz=38;2;255;163;89:*.bz2=38;2;255;163;89:*.xz=38;2;255;163;89:*.7z=38;2;255;163;89:*.rar=38;2;255;163;89"

# eza colors
export EZA_COLORS="di=38;2;0;159;255:ln=38;2;8;192;239:so=38;2;104;205;242:pi=38;2;255;202;0:ex=38;2;7;196;128:bd=38;2;255;163;89:cd=38;2;255;163;89:ur=38;2;7;196;128:uw=38;2;255;202;0:ux=38;2;255;46;63:ue=38;2;255;46;63:gr=38;2;7;196;128:gw=38;2;255;202;0:gx=38;2;255;46;63:tr=38;2;7;196;128:tw=38;2;255;202;0:tx=38;2;255;46;63:sn=38;2;97;213;192:sb=38;2;255;163;89:da=38;2;115;115;115:uu=38;2;0;159;255:un=38;2;225;48;172:gu=38;2;225;48;172:gn=38;2;225;48;172"

# Zsh completion list colors
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*:default' list-prompt '%S%F{#009fff}match %M%f%s'
zstyle ':completion:*:messages' format '%F{#737373}%d%f'
zstyle ':completion:*:warnings' format '%F{#ffca00}no matches%f'

# fzf colors
if [[ "$FZF_DEFAULT_OPTS" != *"--color="* ]]; then
    export FZF_DEFAULT_OPTS="${FZF_DEFAULT_OPTS:+$FZF_DEFAULT_OPTS }--color=fg:#fafafa,bg:#0a0a0a,hl:#009fff --color=fg+:#fafafa,bg+:#1d1d1d,hl+:#69b1ff --color=info:#ffca00,prompt:#009fff,pointer:#e130ac --color=marker:#07c480,spinner:#08c0ef,header:#737373 --color=border:#636363,label:#a3a3a3,query:#fafafa"
fi

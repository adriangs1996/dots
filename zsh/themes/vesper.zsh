# ══════════════════════════════════════════════════════════════════════════════
# Vesper - Zsh Color Scheme
# Based on raunofreiberg/vesper
# Warm peach and mint accents on a near-black minimal base.
# ══════════════════════════════════════════════════════════════════════════════
#
# Source this file after zsh-syntax-highlighting is loaded.

# Palette reference:
#   bg:       #101010
#   surface:  #232323
#   fg:       #ffffff
#   muted:    #7e7e7e
#   peach:    #ffc799
#   mint:     #99ffe4
#   green:    #90b99f
#   yellow:   #e6b99d
#   red:      #ff8080
#   magenta:  #e29eca
#   purple:   #aca1cf
#   gray:     #a0a0a0

# zsh-syntax-highlighting
if (( ${+ZSH_HIGHLIGHT_STYLES} )); then
    # Commands and executables
    ZSH_HIGHLIGHT_STYLES[command]='fg=#ffc799'
    ZSH_HIGHLIGHT_STYLES[builtin]='fg=#ffc799'
    ZSH_HIGHLIGHT_STYLES[alias]='fg=#ffc799'
    ZSH_HIGHLIGHT_STYLES[function]='fg=#ffc799'
    ZSH_HIGHLIGHT_STYLES[precommand]='fg=#ffc799,underline'
    ZSH_HIGHLIGHT_STYLES[hashed-command]='fg=#ffc799'

    # Command substitutions
    ZSH_HIGHLIGHT_STYLES[command-substitution]='fg=#99ffe4'
    ZSH_HIGHLIGHT_STYLES[command-substitution-unquoted]='fg=#99ffe4'
    ZSH_HIGHLIGHT_STYLES[command-substitution-delimiter]='fg=#aca1cf'
    ZSH_HIGHLIGHT_STYLES[command-substitution-delimiter-unquoted]='fg=#aca1cf'

    # Arguments and options
    ZSH_HIGHLIGHT_STYLES[single-hyphen-option]='fg=#e6b99d'
    ZSH_HIGHLIGHT_STYLES[double-hyphen-option]='fg=#e6b99d'

    # Paths and files
    ZSH_HIGHLIGHT_STYLES[path]='fg=#90b99f,underline'
    ZSH_HIGHLIGHT_STYLES[path_pathseparator]='fg=#90b99f'
    ZSH_HIGHLIGHT_STYLES[path_prefix]='fg=#90b99f,underline'
    ZSH_HIGHLIGHT_STYLES[path_prefix_pathseparator]='fg=#90b99f'
    ZSH_HIGHLIGHT_STYLES[autodirectory]='fg=#90b99f,underline'

    # Strings and quotes
    ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#99ffe4'
    ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#99ffe4'
    ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument]='fg=#99ffe4'
    ZSH_HIGHLIGHT_STYLES[back-quoted-argument]='fg=#99ffe4'
    ZSH_HIGHLIGHT_STYLES[back-quoted-argument-unclosed]='fg=#ff8080'
    ZSH_HIGHLIGHT_STYLES[single-quoted-argument-unclosed]='fg=#ff8080'
    ZSH_HIGHLIGHT_STYLES[double-quoted-argument-unclosed]='fg=#ff8080'
    ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument-unclosed]='fg=#ff8080'
    ZSH_HIGHLIGHT_STYLES[rc-quote]='fg=#e29eca'

    # Variables and file descriptors
    ZSH_HIGHLIGHT_STYLES[dollar-double-quoted-argument]='fg=#ffc799'
    ZSH_HIGHLIGHT_STYLES[assign]='fg=#ffffff'
    ZSH_HIGHLIGHT_STYLES[named-fd]='fg=#ffffff'
    ZSH_HIGHLIGHT_STYLES[numeric-fd]='fg=#ffffff'

    # Shell language
    ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=#a0a0a0,bold'
    ZSH_HIGHLIGHT_STYLES[globbing]='fg=#e6b99d'
    ZSH_HIGHLIGHT_STYLES[history-expansion]='fg=#e6b99d'
    ZSH_HIGHLIGHT_STYLES[commandseparator]='fg=#aca1cf'
    ZSH_HIGHLIGHT_STYLES[redirection]='fg=#aca1cf'
    ZSH_HIGHLIGHT_STYLES[arg0]='fg=#ffc799'

    # Comments and errors
    ZSH_HIGHLIGHT_STYLES[comment]='fg=#8b8b8b,italic'
    ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#ff8080'

    # Defaults and aliases
    ZSH_HIGHLIGHT_STYLES[default]='fg=#ffffff'
    ZSH_HIGHLIGHT_STYLES[suffix-alias]='fg=#ffc799,underline'
    ZSH_HIGHLIGHT_STYLES[global-alias]='fg=#ffc799'
fi

# zsh-autosuggestions
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#505050'

# Directory listing colors
export LS_COLORS="di=38;2;255;199;153:ln=38;2;172;161;207:so=38;2;144;185;159:pi=38;2;230;185;157:ex=38;2;153;255;228:bd=38;2;245;161;145:cd=38;2;245;161;145:su=38;2;255;128;128:sg=38;2;255;128;128:tw=38;2;255;199;153:ow=38;2;255;199;153:*.tar=38;2;230;185;157:*.zip=38;2;230;185;157:*.gz=38;2;230;185;157:*.bz2=38;2;230;185;157:*.xz=38;2;230;185;157:*.7z=38;2;230;185;157:*.rar=38;2;230;185;157"

# eza colors
export EZA_COLORS="di=38;2;255;199;153:ln=38;2;172;161;207:so=38;2;144;185;159:pi=38;2;230;185;157:ex=38;2;153;255;228:bd=38;2;245;161;145:cd=38;2;245;161;145:ur=38;2;153;255;228:uw=38;2;230;185;157:ux=38;2;255;128;128:ue=38;2;255;128;128:gr=38;2;153;255;228:gw=38;2;230;185;157:gx=38;2;255;128;128:tr=38;2;153;255;228:tw=38;2;230;185;157:tx=38;2;255;128;128:sn=38;2;144;185;159:sb=38;2;230;185;157:da=38;2;126;126;126:uu=38;2;255;199;153:un=38;2;226;158;202:gu=38;2;226;158;202:gn=38;2;226;158;202"

# Zsh completion list colors
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*:default' list-prompt '%S%F{#ffc799}match %M%f%s'
zstyle ':completion:*:messages' format '%F{#8b8b8b}%d%f'
zstyle ':completion:*:warnings' format '%F{#e6b99d}no matches%f'

# fzf colors
if [[ "$FZF_DEFAULT_OPTS" != *"--color="* ]]; then
    export FZF_DEFAULT_OPTS="${FZF_DEFAULT_OPTS:+$FZF_DEFAULT_OPTS }--color=fg:#ffffff,bg:#101010,hl:#ffc799 --color=fg+:#ffffff,bg+:#232323,hl+:#ffc799 --color=info:#e6b99d,prompt:#ffc799,pointer:#e29eca --color=marker:#99ffe4,spinner:#aca1cf,header:#7e7e7e --color=border:#505050,label:#a0a0a0,query:#ffffff"
fi

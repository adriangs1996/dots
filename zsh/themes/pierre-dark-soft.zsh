# Pierre Dark Soft - Zsh Color Scheme
# Mirrors ~/.config/nvim/lua/pierre/init.lua palettes["dark-soft"].
# Source this file after zsh-syntax-highlighting is loaded.

_pierre_dark_soft_apply() {
    local bg_editor="#171717"
    local bg_inset="#262626"
    local fg_base="#d4d4d4"
    local fg2="#8a8a8a"
    local syntax_comment="#636363"
    local syntax_string="#8cda94"
    local syntax_number="#96d9f6"
    local syntax_keyword="#ff91a8"
    local syntax_regexp="#92dde4"
    local syntax_func="#ba8ffd"
    local syntax_type="#e290f0"
    local syntax_variable="#d4d4d4"
    local syntax_operator="#68cdf2"
    local syntax_punctuation="#737373"
    local syntax_constant="#ffde80"
    local syntax_parameter="#ffba82"
    local syntax_decorator="#97c4ff"
    local syntax_escape="#8fe0d0"
    local syntax_attribute="#8eddb2"
    local accent_primary="#69b1ff"
    local accent_subtle="#1f3e5e"
    local state_success="#60d199"
    local state_danger="#ff6762"

    # zsh-syntax-highlighting
    if (( ${+ZSH_HIGHLIGHT_STYLES} )); then
        # Commands and executables
        ZSH_HIGHLIGHT_STYLES[command]="fg=${syntax_func}"
        ZSH_HIGHLIGHT_STYLES[builtin]="fg=${syntax_func}"
        ZSH_HIGHLIGHT_STYLES[alias]="fg=${accent_primary}"
        ZSH_HIGHLIGHT_STYLES[function]="fg=${syntax_func}"
        ZSH_HIGHLIGHT_STYLES[precommand]="fg=${syntax_func},underline"
        ZSH_HIGHLIGHT_STYLES[hashed-command]="fg=${syntax_func}"

        # Command substitutions
        ZSH_HIGHLIGHT_STYLES[command-substitution]="fg=${syntax_operator}"
        ZSH_HIGHLIGHT_STYLES[command-substitution-unquoted]="fg=${syntax_operator}"
        ZSH_HIGHLIGHT_STYLES[command-substitution-delimiter]="fg=${syntax_func}"
        ZSH_HIGHLIGHT_STYLES[command-substitution-delimiter-unquoted]="fg=${syntax_func}"

        # Arguments and options
        ZSH_HIGHLIGHT_STYLES[single-hyphen-option]="fg=${syntax_number}"
        ZSH_HIGHLIGHT_STYLES[double-hyphen-option]="fg=${syntax_number}"

        # Paths and files
        ZSH_HIGHLIGHT_STYLES[path]="fg=${accent_primary},underline"
        ZSH_HIGHLIGHT_STYLES[path_pathseparator]="fg=${syntax_punctuation}"
        ZSH_HIGHLIGHT_STYLES[path_prefix]="fg=${accent_primary},underline"
        ZSH_HIGHLIGHT_STYLES[path_prefix_pathseparator]="fg=${syntax_punctuation}"
        ZSH_HIGHLIGHT_STYLES[autodirectory]="fg=${accent_primary},underline"

        # Strings and quotes
        ZSH_HIGHLIGHT_STYLES[single-quoted-argument]="fg=${syntax_string}"
        ZSH_HIGHLIGHT_STYLES[double-quoted-argument]="fg=${syntax_string}"
        ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument]="fg=${syntax_string}"
        ZSH_HIGHLIGHT_STYLES[back-quoted-argument]="fg=${syntax_string}"
        ZSH_HIGHLIGHT_STYLES[back-quoted-argument-unclosed]="fg=${state_danger}"
        ZSH_HIGHLIGHT_STYLES[single-quoted-argument-unclosed]="fg=${state_danger}"
        ZSH_HIGHLIGHT_STYLES[double-quoted-argument-unclosed]="fg=${state_danger}"
        ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument-unclosed]="fg=${state_danger}"
        ZSH_HIGHLIGHT_STYLES[rc-quote]="fg=${syntax_escape}"

        # Variables and file descriptors
        ZSH_HIGHLIGHT_STYLES[dollar-double-quoted-argument]="fg=${syntax_parameter}"
        ZSH_HIGHLIGHT_STYLES[assign]="fg=${syntax_variable}"
        ZSH_HIGHLIGHT_STYLES[named-fd]="fg=${syntax_variable}"
        ZSH_HIGHLIGHT_STYLES[numeric-fd]="fg=${syntax_variable}"

        # Shell language
        ZSH_HIGHLIGHT_STYLES[reserved-word]="fg=${syntax_keyword}"
        ZSH_HIGHLIGHT_STYLES[globbing]="fg=${syntax_constant}"
        ZSH_HIGHLIGHT_STYLES[history-expansion]="fg=${syntax_constant}"
        ZSH_HIGHLIGHT_STYLES[commandseparator]="fg=${syntax_punctuation}"
        ZSH_HIGHLIGHT_STYLES[redirection]="fg=${syntax_operator}"
        ZSH_HIGHLIGHT_STYLES[arg0]="fg=${syntax_func}"

        # Comments and errors
        ZSH_HIGHLIGHT_STYLES[comment]="fg=${syntax_comment},italic"
        ZSH_HIGHLIGHT_STYLES[unknown-token]="fg=${state_danger}"

        # Defaults and aliases
        ZSH_HIGHLIGHT_STYLES[default]="fg=${syntax_variable}"
        ZSH_HIGHLIGHT_STYLES[suffix-alias]="fg=${accent_primary},underline"
        ZSH_HIGHLIGHT_STYLES[global-alias]="fg=${accent_primary}"
    fi

    # zsh-autosuggestions
    ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=${syntax_comment}"

    # Directory listing colors
    export LS_COLORS="di=38;2;105;177;255:ln=38;2;104;205;242:so=38;2;146;221;228:pi=38;2;255;222;128:ex=38;2;96;209;153:bd=38;2;255;186;130:cd=38;2;255;186;130:su=38;2;255;103;98:sg=38;2;255;103;98:tw=38;2;105;177;255:ow=38;2;105;177;255:*.tar=38;2;255;166;133:*.zip=38;2;255;166;133:*.gz=38;2;255;166;133:*.bz2=38;2;255;166;133:*.xz=38;2;255;166;133:*.7z=38;2;255;166;133:*.rar=38;2;255;166;133"

    # eza colors
    export EZA_COLORS="di=38;2;105;177;255:ln=38;2;104;205;242:so=38;2;146;221;228:pi=38;2;255;222;128:ex=38;2;96;209;153:bd=38;2;255;186;130:cd=38;2;255;186;130:ur=38;2;142;221;178:uw=38;2;255;222;128:ux=38;2;255;103;98:ue=38;2;255;103;98:gr=38;2;142;221;178:gw=38;2;255;222;128:gx=38;2;255;103;98:tr=38;2;142;221;178:tw=38;2;255;222;128:tx=38;2;255;103;98:sn=38;2;143;224;208:sb=38;2;255;186;130:da=38;2;99;99;99:uu=38;2;105;177;255:un=38;2;226;144;240:gu=38;2;226;144;240:gn=38;2;226;144;240"

    # Zsh completion list colors
    zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
    zstyle ':completion:*:default' list-prompt "%S%F{${accent_primary}}match %M%f%s"
    zstyle ':completion:*:messages' format "%F{${syntax_comment}}%d%f"
    zstyle ':completion:*:warnings' format "%F{${syntax_constant}}no matches%f"

    # fzf colors
    if [[ "$FZF_DEFAULT_OPTS" != *"--color="* ]]; then
        export FZF_DEFAULT_OPTS="${FZF_DEFAULT_OPTS:+$FZF_DEFAULT_OPTS }--color=fg:${fg_base},bg:${bg_editor},hl:${accent_primary} --color=fg+:${fg_base},bg+:${bg_inset},hl+:${syntax_decorator} --color=info:${syntax_constant},prompt:${accent_primary},pointer:${syntax_type} --color=marker:${syntax_attribute},spinner:${syntax_operator},header:${syntax_comment} --color=border:${syntax_punctuation},label:${fg2},query:${syntax_variable},preview-bg:${bg_editor}"
    fi
}

_pierre_dark_soft_apply
unfunction _pierre_dark_soft_apply

# Catppuccin Mocha - Zsh syntax highlighting
# Peach-first accent mapping for zsh-syntax-highlighting, completions, eza, and fzf.

_catppuccin_mocha_apply() {
    local rosewater="#f5e0dc"
    local flamingo="#f2cdcd"
    local pink="#f5c2e7"
    local mauve="#cba6f7"
    local red="#f38ba8"
    local maroon="#eba0ac"
    local peach="#fab387"
    local yellow="#f9e2af"
    local green="#a6e3a1"
    local teal="#94e2d5"
    local sky="#89dceb"
    local sapphire="#74c7ec"
    local lavender="#b4befe"
    local text="#cdd6f4"
    local subtext1="#bac2de"
    local subtext0="#a6adc8"
    local overlay1="#7f849c"
    local overlay0="#6c7086"
    local surface2="#585b70"
    local surface1="#45475a"
    local surface0="#313244"
    local base="#1e1e2e"

    local accent="${peach}"
    local command_color="${peach}"
    local option_color="${yellow}"
    local path_color="${rosewater}"
    local keyword_color="${mauve}"
    local operator_color="${sky}"
    local substitution_color="${teal}"
    local string_color="${green}"
    local variable_color="${text}"
    local comment_color="${overlay0}"
    local error_color="${red}"

    if (( ${+ZSH_HIGHLIGHT_STYLES} )); then
        typeset -gA ZSH_HIGHLIGHT_STYLES

        ZSH_HIGHLIGHT_STYLES[default]="fg=${text}"
        ZSH_HIGHLIGHT_STYLES[unknown-token]="fg=${error_color},bold"
        ZSH_HIGHLIGHT_STYLES[reserved-word]="fg=${keyword_color},bold"

        ZSH_HIGHLIGHT_STYLES[command]="fg=${command_color},bold"
        ZSH_HIGHLIGHT_STYLES[builtin]="fg=${command_color}"
        ZSH_HIGHLIGHT_STYLES[function]="fg=${command_color},italic"
        ZSH_HIGHLIGHT_STYLES[hashed-command]="fg=${command_color}"
        ZSH_HIGHLIGHT_STYLES[precommand]="fg=${command_color},underline"
        ZSH_HIGHLIGHT_STYLES[arg0]="fg=${command_color},bold"
        ZSH_HIGHLIGHT_STYLES[alias]="fg=${accent},bold"
        ZSH_HIGHLIGHT_STYLES[suffix-alias]="fg=${accent},underline"
        ZSH_HIGHLIGHT_STYLES[global-alias]="fg=${accent},bold"

        ZSH_HIGHLIGHT_STYLES[single-hyphen-option]="fg=${option_color}"
        ZSH_HIGHLIGHT_STYLES[double-hyphen-option]="fg=${option_color},bold"

        ZSH_HIGHLIGHT_STYLES[path]="fg=${path_color},underline"
        ZSH_HIGHLIGHT_STYLES[path_pathseparator]="fg=${overlay1}"
        ZSH_HIGHLIGHT_STYLES[path_prefix]="fg=${path_color},underline"
        ZSH_HIGHLIGHT_STYLES[path_prefix_pathseparator]="fg=${overlay1}"
        ZSH_HIGHLIGHT_STYLES[autodirectory]="fg=${path_color},underline,bold"

        ZSH_HIGHLIGHT_STYLES[single-quoted-argument]="fg=${string_color}"
        ZSH_HIGHLIGHT_STYLES[double-quoted-argument]="fg=${string_color}"
        ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument]="fg=${string_color}"
        ZSH_HIGHLIGHT_STYLES[back-quoted-argument]="fg=${substitution_color}"
        ZSH_HIGHLIGHT_STYLES[back-double-quoted-argument]="fg=${substitution_color}"
        ZSH_HIGHLIGHT_STYLES[back-dollar-quoted-argument]="fg=${substitution_color}"
        ZSH_HIGHLIGHT_STYLES[rc-quote]="fg=${maroon}"
        ZSH_HIGHLIGHT_STYLES[back-quoted-argument-unclosed]="fg=${error_color},bold"
        ZSH_HIGHLIGHT_STYLES[single-quoted-argument-unclosed]="fg=${error_color},bold"
        ZSH_HIGHLIGHT_STYLES[double-quoted-argument-unclosed]="fg=${error_color},bold"
        ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument-unclosed]="fg=${error_color},bold"

        ZSH_HIGHLIGHT_STYLES[dollar-double-quoted-argument]="fg=${yellow}"
        ZSH_HIGHLIGHT_STYLES[assign]="fg=${variable_color}"
        ZSH_HIGHLIGHT_STYLES[named-fd]="fg=${lavender}"
        ZSH_HIGHLIGHT_STYLES[numeric-fd]="fg=${lavender}"

        ZSH_HIGHLIGHT_STYLES[command-substitution]="fg=${substitution_color}"
        ZSH_HIGHLIGHT_STYLES[command-substitution-unquoted]="fg=${substitution_color}"
        ZSH_HIGHLIGHT_STYLES[command-substitution-delimiter]="fg=${accent},bold"
        ZSH_HIGHLIGHT_STYLES[command-substitution-delimiter-unquoted]="fg=${accent},bold"
        ZSH_HIGHLIGHT_STYLES[process-substitution]="fg=${operator_color}"
        ZSH_HIGHLIGHT_STYLES[process-substitution-delimiter]="fg=${accent},bold"
        ZSH_HIGHLIGHT_STYLES[arithmetic-expansion]="fg=${yellow}"
        ZSH_HIGHLIGHT_STYLES[arithmetic-expansion-delimiter]="fg=${accent},bold"

        ZSH_HIGHLIGHT_STYLES[globbing]="fg=${yellow},bold"
        ZSH_HIGHLIGHT_STYLES[history-expansion]="fg=${yellow},bold"
        ZSH_HIGHLIGHT_STYLES[redirection]="fg=${operator_color},bold"
        ZSH_HIGHLIGHT_STYLES[commandseparator]="fg=${overlay1}"
        ZSH_HIGHLIGHT_STYLES[comment]="fg=${comment_color},italic"

        ZSH_HIGHLIGHT_STYLES[bracket-error]="fg=${error_color},bold"
        ZSH_HIGHLIGHT_STYLES[bracket-level-1]="fg=${accent},bold"
        ZSH_HIGHLIGHT_STYLES[bracket-level-2]="fg=${mauve},bold"
        ZSH_HIGHLIGHT_STYLES[bracket-level-3]="fg=${sky},bold"
        ZSH_HIGHLIGHT_STYLES[bracket-level-4]="fg=${teal},bold"
        ZSH_HIGHLIGHT_STYLES[bracket-level-5]="fg=${yellow},bold"
        ZSH_HIGHLIGHT_STYLES[cursor-matchingbracket]="fg=${base},bg=${accent},bold"
    fi

    if (( ${+ZSH_HIGHLIGHT_PATTERNS} )); then
        typeset -gA ZSH_HIGHLIGHT_PATTERNS
        ZSH_HIGHLIGHT_PATTERNS+=(
            'sudo' "fg=${red},bold"
            'doas' "fg=${red},bold"
            'rm -rf *' "fg=${red},bold"
            'git *' "fg=${mauve}"
            '*TODO*' "fg=${yellow},bold"
            '*FIXME*' "fg=${red},bold"
        )
    fi

    ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=${overlay0}"

    export LS_COLORS="di=38;2;250;179;135:ln=38;2;137;220;235:so=38;2;148;226;213:pi=38;2;249;226;175:ex=38;2;166;227;161:bd=38;2;250;179;135:cd=38;2;250;179;135:su=38;2;243;139;168:sg=38;2;243;139;168:tw=38;2;250;179;135:ow=38;2;250;179;135:*.tar=38;2;250;179;135:*.zip=38;2;250;179;135:*.gz=38;2;250;179;135:*.bz2=38;2;250;179;135:*.xz=38;2;250;179;135:*.7z=38;2;250;179;135:*.rar=38;2;250;179;135"
    export EZA_COLORS="di=38;2;250;179;135:ln=38;2;137;220;235:so=38;2;148;226;213:pi=38;2;249;226;175:ex=38;2;166;227;161:bd=38;2;250;179;135:cd=38;2;250;179;135:ur=38;2;166;227;161:uw=38;2;249;226;175:ux=38;2;243;139;168:ue=38;2;243;139;168:gr=38;2;166;227;161:gw=38;2;249;226;175:gx=38;2;243;139;168:tr=38;2;166;227;161:tw=38;2;249;226;175:tx=38;2;243;139;168:sn=38;2;148;226;213:sb=38;2;250;179;135:da=38;2;108;112;134:uu=38;2;250;179;135:un=38;2;245;194;231:gu=38;2;245;194;231:gn=38;2;245;194;231"

    zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
    zstyle ':completion:*:default' list-prompt "%S%F{${accent}}match %M%f%s"
    zstyle ':completion:*:descriptions' format "%F{${subtext1}}%B%d%b%f"
    zstyle ':completion:*:messages' format "%F{${comment_color}}%d%f"
    zstyle ':completion:*:warnings' format "%F{${error_color}}no matches%f"

    local fzf_colors="--color=fg:${text},bg:${base},hl:${accent} --color=fg+:${text},bg+:${surface0},hl+:${accent} --color=info:${yellow},prompt:${accent},pointer:${accent},marker:${green},spinner:${sky},header:${overlay1} --color=border:${surface1},label:${subtext1},query:${text},preview-bg:${base}"
    if [[ "${FZF_DEFAULT_OPTS-}" != *"--color="* ]]; then
        export FZF_DEFAULT_OPTS="${FZF_DEFAULT_OPTS:+$FZF_DEFAULT_OPTS }${fzf_colors}"
    fi
}

_catppuccin_mocha_apply
unfunction _catppuccin_mocha_apply

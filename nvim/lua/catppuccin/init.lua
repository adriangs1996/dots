-- Pure Lua Catppuccin theme for this Neovim config.

local M = {}

local function build_palette(p)
  p.none = "NONE"
  p.fg = p.text
  p.bglighter = p.surface1
  p.bglight = p.surface0
  p.bg = p.base
  p.bgdark = p.mantle
  p.bgdarker = p.crust
  p.comment = p.overlay0
  p.selection = p.surface1
  p.subtle = p.surface0
  p.cyan = p.teal
  p.orange = p.peach
  p.purple = p.mauve
  p.ansi = {
    black = p.surface1,
    red = p.red,
    green = p.green,
    yellow = p.yellow,
    blue = p.blue,
    magenta = p.pink,
    cyan = p.teal,
    white = p.subtext1,
    bright_black = p.surface2,
    bright_red = p.red,
    bright_green = p.green,
    bright_yellow = p.yellow,
    bright_blue = p.blue,
    bright_magenta = p.mauve,
    bright_cyan = p.sky,
    bright_white = p.text,
  }
  return p
end

local palettes = {
  latte = build_palette({
    name = "latte",
    dark = false,
    rosewater = "#dc8a78",
    flamingo = "#dd7878",
    pink = "#ea76cb",
    mauve = "#8839ef",
    red = "#d20f39",
    maroon = "#e64553",
    peach = "#fe640b",
    yellow = "#df8e1d",
    green = "#40a02b",
    teal = "#179299",
    sky = "#04a5e5",
    sapphire = "#209fb5",
    blue = "#1e66f5",
    lavender = "#7287fd",
    text = "#4c4f69",
    subtext1 = "#5c5f77",
    subtext0 = "#6c6f85",
    overlay2 = "#7c7f93",
    overlay1 = "#8c8fa1",
    overlay0 = "#9ca0b0",
    surface2 = "#acb0be",
    surface1 = "#bcc0cc",
    surface0 = "#ccd0da",
    base = "#eff1f5",
    mantle = "#e6e9ef",
    crust = "#dce0e8",
  }),
  frappe = build_palette({
    name = "frappe",
    dark = true,
    rosewater = "#f2d5cf",
    flamingo = "#eebebe",
    pink = "#f4b8e4",
    mauve = "#ca9ee6",
    red = "#e78284",
    maroon = "#ea999c",
    peach = "#ef9f76",
    yellow = "#e5c890",
    green = "#a6d189",
    teal = "#81c8be",
    sky = "#99d1db",
    sapphire = "#85c1dc",
    blue = "#8caaee",
    lavender = "#babbf1",
    text = "#c6d0f5",
    subtext1 = "#b5bfe2",
    subtext0 = "#a5adce",
    overlay2 = "#949cbb",
    overlay1 = "#838ba7",
    overlay0 = "#737994",
    surface2 = "#626880",
    surface1 = "#51576d",
    surface0 = "#414559",
    base = "#303446",
    mantle = "#292c3c",
    crust = "#232634",
  }),
  macchiato = build_palette({
    name = "macchiato",
    dark = true,
    rosewater = "#f4dbd6",
    flamingo = "#f0c6c6",
    pink = "#f5bde6",
    mauve = "#c6a0f6",
    red = "#ed8796",
    maroon = "#ee99a0",
    peach = "#f5a97f",
    yellow = "#eed49f",
    green = "#a6da95",
    teal = "#8bd5ca",
    sky = "#91d7e3",
    sapphire = "#7dc4e4",
    blue = "#8aadf4",
    lavender = "#b7bdf8",
    text = "#cad3f5",
    subtext1 = "#b8c0e0",
    subtext0 = "#a5adcb",
    overlay2 = "#939ab7",
    overlay1 = "#8087a2",
    overlay0 = "#6e738d",
    surface2 = "#5b6078",
    surface1 = "#494d64",
    surface0 = "#363a4f",
    base = "#24273a",
    mantle = "#1e2030",
    crust = "#181926",
  }),
  mocha = build_palette({
    name = "mocha",
    dark = true,
    rosewater = "#f5e0dc",
    flamingo = "#f2cdcd",
    pink = "#f5c2e7",
    mauve = "#cba6f7",
    red = "#f38ba8",
    maroon = "#eba0ac",
    peach = "#fab387",
    yellow = "#f9e2af",
    green = "#a6e3a1",
    teal = "#94e2d5",
    sky = "#89dceb",
    sapphire = "#74c7ec",
    blue = "#89b4fa",
    lavender = "#b4befe",
    text = "#cdd6f4",
    subtext1 = "#bac2de",
    subtext0 = "#a6adc8",
    overlay2 = "#9399b2",
    overlay1 = "#7f849c",
    overlay0 = "#6c7086",
    surface2 = "#585b70",
    surface1 = "#45475a",
    surface0 = "#313244",
    base = "#1e1e2e",
    mantle = "#181825",
    crust = "#11111b",
  }),
}

M.palette = palettes
M.flavours = palettes
M.flavors = palettes

local aliases = {
  [""] = "mocha",
  default = "mocha",
  catppuccin = "mocha",
  ["catppuccin-nvim"] = "mocha",
  latte = "latte",
  frappe = "frappe",
  macchiato = "macchiato",
  mocha = "mocha",
  ["catppuccin-latte"] = "latte",
  ["catppuccin-frappe"] = "frappe",
  ["catppuccin-macchiato"] = "macchiato",
  ["catppuccin-mocha"] = "mocha",
}

local function normalize_variant(variant)
  if type(variant) ~= "string" then
    return nil
  end

  local key = variant:lower():gsub("%s+", "_")
  if aliases[key] then
    return aliases[key]
  end

  key = key:gsub("^catppuccin[_%-]?", ""):gsub("%-", "_")
  return aliases[key] or (palettes[key] and key) or nil
end

local function default_variant()
  local variant = normalize_variant(vim.g.catppuccin_current_variant)
    or normalize_variant(vim.g.catppuccin_variant)
    or normalize_variant(vim.g.catppuccin_flavour)
    or normalize_variant(vim.g.catppuccin_flavor)
    or normalize_variant(vim.g.colors_name)

  if variant then
    return variant
  end

  return vim.o.background == "light" and "latte" or "mocha"
end

local function hex_to_rgb(hex)
  hex = hex:gsub("#", "")
  return tonumber(hex:sub(1, 2), 16), tonumber(hex:sub(3, 4), 16), tonumber(hex:sub(5, 6), 16)
end

local function blend(fg, bg, alpha)
  local fr, fg_, fb = hex_to_rgb(fg)
  local br, bg_, bb = hex_to_rgb(bg)
  local function channel(a, b)
    return math.floor((a * alpha) + (b * (1 - alpha)) + 0.5)
  end
  return string.format("#%02x%02x%02x", channel(fr, br), channel(fg_, bg_), channel(fb, bb))
end

local function global_enabled(name, default)
  local value = vim.g[name]
  if value == nil then
    return default
  end

  return value ~= false and value ~= 0
end

local function colors_for(variant)
  variant = normalize_variant(variant) or default_variant()
  local p = palettes[variant] or palettes.mocha
  local is_dark = p.dark ~= false
  local muted = p.subtext1
  local dim = p.overlay1
  local faint = p.overlay0
  local elevated = is_dark and p.mantle or p.base
  local inset = p.surface0

  return {
    variant = variant,
    raw = p,
    is_dark = is_dark,
    bg = {
      editor = p.bg,
      window = p.bgdark,
      inset = inset,
      elevated = elevated,
      lighter = p.bglighter,
      light = p.bglight,
      dark = p.bgdark,
      darker = p.bgdarker,
    },
    fg = {
      base = p.fg,
      fg1 = p.fg,
      fg2 = muted,
      fg3 = dim,
      fg4 = faint,
    },
    border = {
      window = p.bgdarker,
      editor = p.surface0,
      indent_guide = p.surface0,
      indent_guide_active = p.surface2,
      inset = p.surface1,
      elevated = p.surface1,
    },
    accent = {
      primary = p.peach,
      secondary = p.pink,
      link = p.sapphire,
      subtle = p.selection,
      contrast = p.bg,
    },
    states = {
      merge = p.purple,
      success = p.green,
      danger = p.red,
      warn = p.orange,
      info = p.sapphire,
    },
    syntax = {
      comment = p.comment,
      string = p.green,
      number = p.peach,
      keyword = p.mauve,
      regexp = p.red,
      func = p.blue,
      method = p.blue,
      type = p.yellow,
      interface = p.sapphire,
      variable = p.fg,
      operator = p.red,
      punctuation = p.overlay2,
      constant = p.peach,
      enum = p.yellow,
      enum_member = p.red,
      parameter = p.lavender,
      property = p.peach,
      namespace = p.yellow,
      macro = p.red,
      preproc = p.red,
      decorator = p.red,
      escape = p.flamingo,
      invalid = p.red,
      tag = p.red,
      attribute = p.peach,
    },
  }
end

M.colors = colors_for

local function set(group, spec)
  vim.api.nvim_set_hl(0, group, spec)
end

local function link(group, target)
  set(group, { link = target })
end

local function set_terminal_colors(p)
  local ansi = {
    p.ansi.black,
    p.ansi.red,
    p.ansi.green,
    p.ansi.yellow,
    p.ansi.blue,
    p.ansi.magenta,
    p.ansi.cyan,
    p.ansi.white,
    p.ansi.bright_black,
    p.ansi.bright_red,
    p.ansi.bright_green,
    p.ansi.bright_yellow,
    p.ansi.bright_blue,
    p.ansi.bright_magenta,
    p.ansi.bright_cyan,
    p.ansi.bright_white,
  }

  for index, color in ipairs(ansi) do
    vim.g["terminal_color_" .. (index - 1)] = color
  end
  vim.g.terminal_ansi_colors = ansi
end

local function resolve_options(opts)
  local user_opts = opts or {}
  opts = vim.tbl_deep_extend("force", {
    variant = vim.g.catppuccin_variant or vim.g.catppuccin_flavour or vim.g.catppuccin_flavor,
    transparent = global_enabled("catppuccin_transparent", false),
    bold = global_enabled("catppuccin_bold", true),
    italic = global_enabled("catppuccin_italic", true),
    underline = global_enabled("catppuccin_underline", true),
    undercurl = global_enabled("catppuccin_undercurl", true),
    strikethrough = global_enabled("catppuccin_strikethrough", true),
    high_contrast_diff = global_enabled("catppuccin_high_contrast_diff", false),
    name = "catppuccin",
  }, user_opts)

  opts.variant = user_opts.variant or user_opts.flavour or user_opts.flavor or opts.variant
  if opts.transparent_background ~= nil then
    opts.transparent = opts.transparent_background
  end
  if opts.no_bold == true then
    opts.bold = false
  end
  if opts.no_italic == true then
    opts.italic = false
  end
  if opts.no_underline == true then
    opts.underline = false
  end
  if opts.no_undercurl == true then
    opts.undercurl = false
  end
  if opts.no_strikethrough == true then
    opts.strikethrough = false
  end

  opts.variant = normalize_variant(opts.variant) or default_variant()
  opts.italic_comments = opts.italic_comments
  if opts.italic_comments == nil then
    opts.italic_comments = opts.italic
  end

  return opts
end

function M.lualine_theme(variant)
  local c = colors_for(variant)
  local p = c.raw

  return {
    normal = {
      a = { fg = c.accent.contrast, bg = c.accent.primary, gui = "bold" },
      b = { fg = c.accent.primary, bg = c.bg.inset },
      c = { fg = c.fg.fg2, bg = c.bg.window },
    },
    insert = {
      a = { fg = p.bg, bg = c.states.success, gui = "bold" },
      b = { fg = c.states.success, bg = c.bg.inset },
    },
    visual = {
      a = { fg = p.bg, bg = c.syntax.keyword, gui = "bold" },
      b = { fg = c.syntax.keyword, bg = c.bg.inset },
    },
    replace = {
      a = { fg = p.bg, bg = c.states.danger, gui = "bold" },
      b = { fg = c.states.danger, bg = c.bg.inset },
    },
    command = {
      a = { fg = p.bg, bg = c.states.warn, gui = "bold" },
      b = { fg = c.states.warn, bg = c.bg.inset },
    },
    terminal = {
      a = { fg = p.bg, bg = c.states.info, gui = "bold" },
      b = { fg = c.states.info, bg = c.bg.inset },
    },
    inactive = {
      a = { fg = c.fg.fg4, bg = c.bg.window },
      b = { fg = c.fg.fg4, bg = c.bg.window },
      c = { fg = c.fg.fg3, bg = c.bg.window },
    },
  }
end

function M.bufferline_highlights(variant)
  local c = colors_for(variant)
  local fill = c.bg.window
  local tab = c.bg.window
  local selected = c.bg.editor
  local visible = c.bg.window
  local muted = c.fg.fg3
  local subtle = c.fg.fg4

  return {
    fill = { bg = fill },
    background = { fg = muted, bg = tab },
    tab = { fg = muted, bg = tab },
    tab_selected = { fg = c.fg.base, bg = selected, bold = true },
    tab_separator = { fg = fill, bg = tab },
    tab_separator_selected = { fg = fill, bg = selected },
    tab_close = { fg = subtle, bg = tab },
    close_button = { fg = subtle, bg = tab },
    close_button_visible = { fg = muted, bg = visible },
    close_button_selected = { fg = c.states.danger, bg = selected },
    buffer_visible = { fg = c.fg.fg2, bg = visible },
    buffer_selected = { fg = c.fg.base, bg = selected, bold = true, italic = false },
    numbers = { fg = subtle, bg = tab },
    numbers_visible = { fg = muted, bg = visible },
    numbers_selected = { fg = c.fg.fg2, bg = selected, bold = true },
    diagnostic = { fg = subtle, bg = tab },
    diagnostic_visible = { fg = muted, bg = visible },
    diagnostic_selected = { fg = c.fg.fg2, bg = selected, bold = true },
    hint = { fg = c.states.info, sp = c.states.info, bg = tab },
    hint_visible = { fg = c.states.info, bg = visible },
    hint_selected = { fg = c.states.info, sp = c.states.info, bg = selected, bold = true },
    hint_diagnostic = { fg = c.states.info, sp = c.states.info, bg = tab },
    hint_diagnostic_visible = { fg = c.states.info, bg = visible },
    hint_diagnostic_selected = { fg = c.states.info, sp = c.states.info, bg = selected, bold = true },
    info = { fg = c.states.info, sp = c.states.info, bg = tab },
    info_visible = { fg = c.states.info, bg = visible },
    info_selected = { fg = c.states.info, sp = c.states.info, bg = selected, bold = true },
    info_diagnostic = { fg = c.states.info, sp = c.states.info, bg = tab },
    info_diagnostic_visible = { fg = c.states.info, bg = visible },
    info_diagnostic_selected = { fg = c.states.info, sp = c.states.info, bg = selected, bold = true },
    warning = { fg = c.states.warn, sp = c.states.warn, bg = tab },
    warning_visible = { fg = c.states.warn, bg = visible },
    warning_selected = { fg = c.states.warn, sp = c.states.warn, bg = selected, bold = true },
    warning_diagnostic = { fg = c.states.warn, sp = c.states.warn, bg = tab },
    warning_diagnostic_visible = { fg = c.states.warn, bg = visible },
    warning_diagnostic_selected = { fg = c.states.warn, sp = c.states.warn, bg = selected, bold = true },
    error = { fg = c.states.danger, sp = c.states.danger, bg = tab },
    error_visible = { fg = c.states.danger, bg = visible },
    error_selected = { fg = c.states.danger, sp = c.states.danger, bg = selected, bold = true },
    error_diagnostic = { fg = c.states.danger, sp = c.states.danger, bg = tab },
    error_diagnostic_visible = { fg = c.states.danger, bg = visible },
    error_diagnostic_selected = { fg = c.states.danger, sp = c.states.danger, bg = selected, bold = true },
    modified = { fg = c.states.warn, bg = tab },
    modified_visible = { fg = c.states.warn, bg = visible },
    modified_selected = { fg = c.states.warn, bg = selected },
    duplicate = { fg = muted, bg = tab, italic = false },
    duplicate_visible = { fg = muted, bg = visible, italic = false },
    duplicate_selected = { fg = c.fg.fg2, bg = selected, italic = false },
    separator = { fg = fill, bg = tab },
    separator_visible = { fg = fill, bg = visible },
    separator_selected = { fg = fill, bg = selected },
    indicator_visible = { fg = fill, bg = visible },
    indicator_selected = { fg = c.accent.primary, bg = selected, sp = c.accent.primary },
    pick = { fg = c.states.warn, bg = tab, bold = true },
    pick_visible = { fg = c.states.warn, bg = visible, bold = true },
    pick_selected = { fg = c.states.warn, bg = selected, bold = true },
    offset_separator = { fg = c.border.window, bg = fill },
    trunc_marker = { fg = subtle, bg = fill },
  }
end

local function set_catppuccin_groups(c, opts, bg_editor)
  local p = c.raw
  set("CatppuccinBgLight", { bg = p.bglight })
  set("CatppuccinBgLighter", { bg = p.bglighter })
  set("CatppuccinBgDark", { bg = p.bgdark })
  set("CatppuccinBgDarker", { bg = p.bgdarker })
  set("CatppuccinFg", { fg = p.fg })
  set("CatppuccinFgBold", { fg = p.fg, bold = opts.bold })
  set("CatppuccinFgItalic", { fg = p.fg, italic = opts.italic })
  set("CatppuccinFgUnderline", { fg = p.fg, underline = opts.underline })
  set("CatppuccinFgStrikethrough", { fg = p.fg, strikethrough = opts.strikethrough })
  set("CatppuccinComment", { fg = p.comment, italic = opts.italic_comments })
  set("CatppuccinCommentBold", { fg = p.comment, bold = opts.bold })
  set("CatppuccinSelection", { bg = p.selection })
  set("CatppuccinSubtle", { fg = p.subtle })
  set("CatppuccinCyan", { fg = p.cyan })
  set("CatppuccinCyanItalic", { fg = p.cyan, italic = opts.italic })
  set("CatppuccinGreen", { fg = p.green })
  set("CatppuccinGreenBold", { fg = p.green, bold = opts.bold })
  set("CatppuccinGreenItalic", { fg = p.green, italic = opts.italic })
  set("CatppuccinGreenItalicUnderline", { fg = p.green, italic = opts.italic, underline = opts.underline })
  set("CatppuccinOrange", { fg = p.orange })
  set("CatppuccinOrangeBold", { fg = p.orange, bold = opts.bold })
  set("CatppuccinOrangeItalic", { fg = p.orange, italic = opts.italic })
  set("CatppuccinOrangeBoldItalic", { fg = p.orange, bold = opts.bold, italic = opts.italic })
  set("CatppuccinOrangeInverse", { fg = p.bg, bg = p.orange })
  set("CatppuccinPink", { fg = p.pink })
  set("CatppuccinPinkItalic", { fg = p.pink, italic = opts.italic })
  set("CatppuccinMauve", { fg = p.mauve })
  set("CatppuccinMauveBold", { fg = p.mauve, bold = opts.bold })
  set("CatppuccinMauveItalic", { fg = p.mauve, italic = opts.italic })
  set("CatppuccinPurple", { fg = p.purple })
  set("CatppuccinPurpleBold", { fg = p.purple, bold = opts.bold })
  set("CatppuccinPurpleItalic", { fg = p.purple, italic = opts.italic })
  set("CatppuccinRed", { fg = p.red })
  set("CatppuccinRedInverse", { fg = p.fg, bg = p.red })
  set("CatppuccinYellow", { fg = p.yellow })
  set("CatppuccinYellowItalic", { fg = p.yellow, italic = opts.italic })
  set("CatppuccinError", { fg = p.red })
  set("CatppuccinErrorLine", { sp = p.red, undercurl = opts.undercurl })
  set("CatppuccinWarnLine", { sp = p.orange, undercurl = opts.undercurl })
  set("CatppuccinInfoLine", { sp = p.cyan, undercurl = opts.undercurl })
  set("CatppuccinTodo", { fg = p.bg, bg = p.cyan, bold = opts.bold })
  set("CatppuccinSearch", { fg = p.bg, bg = p.green })
  set("CatppuccinBoundary", { fg = p.comment, bg = bg_editor })
  set("CatppuccinWinSeparator", { fg = c.border.window, bg = bg_editor })
  set("CatppuccinLink", { fg = p.cyan, underline = opts.underline })
  set("CatppuccinDiffChange", { fg = opts.high_contrast_diff and p.yellow or p.orange })
  set("CatppuccinDiffDelete", { fg = p.red, bg = opts.high_contrast_diff and p.red or p.bgdark })
  set("CatppuccinDiffText", { fg = p.bg, bg = p.orange })
  set("CatppuccinInlayHint", { fg = p.comment, bg = c.bg.window })
end

local function set_language_links()
  local links = {
    cssAttrComma = "Delimiter",
    cssAttrRegion = "CatppuccinPink",
    cssAttributeSelector = "CatppuccinGreenItalic",
    cssBraces = "Delimiter",
    cssFunctionComma = "Delimiter",
    cssNoise = "CatppuccinPink",
    cssProp = "CatppuccinCyan",
    cssPseudoClass = "CatppuccinPink",
    cssPseudoClassId = "CatppuccinGreenItalic",
    cssUnitDecorators = "CatppuccinPink",
    cssVendor = "CatppuccinGreenItalic",
    cDefine = "Macro",
    cInclude = "Include",
    cIncluded = "String",
    cMacro = "Macro",
    cPreCondit = "PreCondit",
    cPreProc = "PreProc",
    cppAccess = "Keyword",
    cppCast = "Keyword",
    cppExceptions = "Type",
    cppModifier = "Keyword",
    cppSTLconstant = "Constant",
    cppSTLfunction = "Function",
    cppSTLiterator = "Type",
    cppSTLnamespace = "Namespace",
    cppSTLtype = "Type",
    diffFile = "CatppuccinGreen",
    diffNewFile = "CatppuccinRed",
    diffAdded = "CatppuccinGreen",
    diffLine = "CatppuccinCyanItalic",
    diffRemoved = "CatppuccinRed",
    htmlTag = "CatppuccinFg",
    htmlArg = "CatppuccinGreenItalic",
    htmlTitle = "CatppuccinFg",
    htmlH1 = "CatppuccinFg",
    htmlSpecialChar = "CatppuccinPurple",
    javaScriptBraces = "Delimiter",
    javaScriptNumber = "Constant",
    javaScriptNull = "Constant",
    javaScriptFunction = "Keyword",
    jsArrowFunction = "Operator",
    jsBuiltins = "CatppuccinCyan",
    jsClassDefinition = "CatppuccinCyan",
    jsClassMethodType = "Keyword",
    jsDestructuringAssignment = "CatppuccinOrangeItalic",
    jsDocParam = "CatppuccinOrangeItalic",
    jsDocTags = "Keyword",
    jsDocType = "Type",
    jsDocTypeBrackets = "CatppuccinCyan",
    jsFuncArgOperator = "Operator",
    jsFuncArgs = "CatppuccinOrangeItalic",
    jsFunction = "Keyword",
    jsNull = "Constant",
    jsObjectColon = "CatppuccinPink",
    jsSuper = "CatppuccinPurpleItalic",
    jsTemplateBraces = "Special",
    jsThis = "CatppuccinPurpleItalic",
    jsUndefined = "Constant",
    jsxTag = "Keyword",
    jsxTagName = "Keyword",
    jsxComponentName = "Type",
    jsxCloseTag = "Type",
    jsxAttrib = "CatppuccinGreenItalic",
    jsxCloseString = "Identifier",
    jsxOpenPunct = "Identifier",
    jsonKeyword = "CatppuccinCyan",
    jsonKeywordMatch = "CatppuccinPink",
    luaFunc = "CatppuccinCyan",
    luaTable = "CatppuccinFg",
    luaBraces = "CatppuccinFg",
    luaBuiltIn = "Constant",
    luaDocTag = "Keyword",
    luaErrHand = "CatppuccinCyan",
    luaFuncArgName = "CatppuccinOrangeItalic",
    luaFuncCall = "Function",
    luaLocal = "Keyword",
    luaSpecialTable = "Constant",
    luaSpecialValue = "CatppuccinCyan",
    markdownBlockquote = "CatppuccinCyan",
    markdownBold = "CatppuccinOrangeBold",
    markdownBoldItalic = "CatppuccinOrangeBoldItalic",
    markdownCodeBlock = "CatppuccinGreen",
    markdownCode = "CatppuccinGreen",
    markdownCodeDelimiter = "CatppuccinGreen",
    markdownH1 = "CatppuccinPurpleBold",
    markdownH2 = "markdownH1",
    markdownH3 = "markdownH1",
    markdownH4 = "markdownH1",
    markdownH5 = "markdownH1",
    markdownH6 = "markdownH1",
    markdownHeadingDelimiter = "markdownH1",
    markdownHeadingRule = "markdownH1",
    markdownItalic = "CatppuccinYellowItalic",
    markdownLinkText = "CatppuccinPink",
    markdownListMarker = "CatppuccinCyan",
    markdownOrderedListMarker = "CatppuccinCyan",
    markdownRule = "CatppuccinComment",
    markdownUrl = "CatppuccinLink",
    ocamlModule = "Type",
    ocamlModPath = "Normal",
    ocamlLabel = "CatppuccinOrangeItalic",
    phpClass = "Type",
    phpClasses = "Type",
    phpDocTags = "CatppuccinCyanItalic",
    phpFunction = "Function",
    phpParent = "Normal",
    phpSpecialFunction = "CatppuccinCyan",
    pythonBuiltinFunc = "Function",
    pythonBuiltinObj = "Type",
    pythonBuiltinObject = "Type",
    pythonBuiltinType = "Type",
    pythonClassVar = "CatppuccinOrangeItalic",
    pythonDecorator = "CatppuccinPinkItalic",
    pythonDecoratorName = "CatppuccinPinkItalic",
    pythonExClass = "Type",
    pythonNone = "Constant",
    pythonRun = "Comment",
    rubyBlockArgument = "CatppuccinOrangeItalic",
    rubyBlockParameter = "CatppuccinOrangeItalic",
    rubyClassVariable = "CatppuccinOrangeItalic",
    rubyConstant = "Constant",
    rubyCurlyBlock = "CatppuccinPink",
    rubyGlobalVariable = "CatppuccinOrangeItalic",
    rubyInstanceVariable = "CatppuccinOrangeItalic",
    rubyInterpolationDelimiter = "CatppuccinPink",
    rubyModuleName = "Namespace",
    rubyRegexpDelimiter = "CatppuccinRed",
    rubyStringDelimiter = "CatppuccinYellow",
    rustAttribute = "CatppuccinPinkItalic",
    rustCommentLineDoc = "Comment",
    rustDerive = "CatppuccinPinkItalic",
    rustEnum = "Type",
    rustEnumVariant = "Constant",
    rustFuncCall = "Function",
    rustFuncName = "Function",
    rustIdentifier = "Identifier",
    rustLifetime = "CatppuccinOrangeItalic",
    rustMacro = "Macro",
    rustModPath = "Namespace",
    rustSelf = "CatppuccinOrangeItalic",
    rustStructure = "Type",
    rustTrait = "Interface",
    sassClass = "cssClassName",
    sassClassChar = "cssClassNameDot",
    sassId = "cssIdentifier",
    sassIdChar = "cssIdentifier",
    sassInterpolationDelimiter = "CatppuccinPink",
    sassMixinName = "Function",
    sassProperty = "cssProp",
    sassVariableAssignment = "Operator",
    bashAdminStatement = "Keyword",
    shEscape = "CatppuccinRed",
    shDeref = "CatppuccinOrange",
    shDerefSimple = "CatppuccinOrange",
    shDerefVar = "CatppuccinOrange",
    shFunction = "Function",
    shFunctionKey = "Keyword",
    shOption = "Type",
    shSetList = "Constant",
    shShellVariables = "Constant",
    shSpecial = "Constant",
    shStatement = "Keyword",
    shVariable = "CatppuccinOrange",
    texBeginEndName = "CatppuccinOrangeItalic",
    texBoldItalStyle = "CatppuccinOrangeBoldItalic",
    texBoldStyle = "CatppuccinOrangeBold",
    texInputFile = "CatppuccinOrangeItalic",
    texItalStyle = "CatppuccinYellowItalic",
    texLigature = "CatppuccinPurple",
    texMath = "CatppuccinPurple",
    texMathMatcher = "CatppuccinPurple",
    texMathSymbol = "CatppuccinPurple",
    texSpecialChar = "CatppuccinPurple",
    texSubscripts = "CatppuccinPurple",
    texTitle = "CatppuccinFgBold",
    typescriptAliasDeclaration = "Type",
    typescriptArrayMethod = "Function",
    typescriptArrowFunc = "Operator",
    typescriptArrowFuncArg = "CatppuccinOrangeItalic",
    typescriptAssign = "Operator",
    typescriptBOMWindowProp = "Constant",
    typescriptBinaryOp = "Operator",
    typescriptBraces = "Delimiter",
    typescriptCall = "typescriptArrowFuncArg",
    typescriptClassHeritage = "Type",
    typescriptClassName = "Type",
    typescriptDateMethod = "CatppuccinCyan",
    typescriptDateStaticMethod = "Function",
    typescriptDecorator = "CatppuccinGreenItalic",
    typescriptDefaultParam = "Operator",
    typescriptES6SetMethod = "CatppuccinCyan",
    typescriptEndColons = "Delimiter",
    typescriptEnum = "Type",
    typescriptEnumKeyword = "Keyword",
    typescriptFuncComma = "Delimiter",
    typescriptFuncKeyword = "Keyword",
    typescriptFuncType = "CatppuccinOrangeItalic",
    typescriptFuncTypeArrow = "Operator",
    typescriptGlobal = "Type",
    typescriptGlobalMethod = "CatppuccinCyan",
    typescriptGlobalObjects = "Type",
    typescriptIdentifier = "Identifier",
    typescriptInterfaceHeritage = "Type",
    typescriptInterfaceName = "Type",
    typescriptInterpolationDelimiter = "Keyword",
    typescriptKeywordOp = "Keyword",
    typescriptLogicSymbols = "Operator",
    typescriptMember = "Identifier",
    typescriptMemberOptionality = "Special",
    typescriptObjectColon = "Special",
    typescriptObjectLabel = "Identifier",
    typescriptObjectSpread = "Operator",
    typescriptOperator = "Operator",
    typescriptParamImpl = "CatppuccinOrangeItalic",
    typescriptParens = "Delimiter",
    typescriptPredefinedType = "Type",
    typescriptRestOrSpread = "Operator",
    typescriptTernaryOp = "Operator",
    typescriptTypeAnnotation = "Special",
    typescriptTypeCast = "Operator",
    typescriptTypeParameter = "CatppuccinOrangeItalic",
    typescriptTypeReference = "Type",
    typescriptUnaryOp = "Operator",
    typescriptVariable = "Keyword",
    tsxAttrib = "CatppuccinGreenItalic",
    tsxEqual = "Operator",
    tsxIntrinsicTagName = "Keyword",
    tsxTagName = "Type",
    goBuiltins = "Type",
    goDeclType = "Keyword",
    goDirective = "PreProc",
    goExtraType = "Type",
    goField = "CatppuccinOrange",
    goFunction = "Function",
    goFunctionCall = "Function",
    goMethod = "CatppuccinGreen",
    goPackage = "Namespace",
    goParamName = "CatppuccinOrangeItalic",
    goReceiver = "CatppuccinOrangeItalic",
    goSignedInts = "Type",
    goUnsignedInts = "Type",
    zigBuiltinFn = "CatppuccinPinkItalic",
    zigBuiltinType = "Type",
    zigEscape = "CatppuccinRed",
    zigField = "CatppuccinOrange",
    zigType = "Type",
    zigTypeDecl = "Type",
    vimAutoCmdSfxList = "Type",
    vimAutoEventList = "Type",
    vimEnvVar = "Constant",
    vimFunction = "Function",
    vimHiBang = "Keyword",
    vimOption = "Type",
    vimSetMod = "Keyword",
    vimSetSep = "Delimiter",
    vimUserAttrbCmpltFunc = "Function",
    vimUserFunc = "Function",
    xmlAttrib = "CatppuccinGreenItalic",
    xmlEqual = "Operator",
    xmlTag = "Delimiter",
    xmlTagName = "Statement",
    yamlAlias = "CatppuccinGreenItalicUnderline",
    yamlAnchor = "CatppuccinPinkItalic",
    yamlBlockMappingKey = "CatppuccinCyan",
    yamlFlowCollection = "CatppuccinPink",
    yamlFlowIndicator = "Delimiter",
    yamlNodeTag = "CatppuccinPink",
    yamlPlainScalar = "CatppuccinYellow",
  }

  for group, target in pairs(links) do
    link(group, target)
  end
end

function M.setup(opts)
  opts = resolve_options(opts)
  local c = colors_for(opts.variant)
  local p = c.raw
  local s = c.syntax
  local is_dark = c.is_dark

  vim.o.termguicolors = true
  vim.o.background = is_dark and "dark" or "light"

  vim.cmd("highlight clear")
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end
  vim.g.colors_name = opts.name
  vim.g.catppuccin_current_variant = opts.variant
  vim.g.catppuccin_flavour = opts.variant
  vim.g.catppuccin_flavor = opts.variant
  M.flavour = opts.variant
  M.flavor = opts.variant

  set_terminal_colors(p)

  local bg_editor = opts.transparent and "NONE" or c.bg.editor
  local bg_window = opts.transparent and "NONE" or c.bg.window
  local bg_inset = opts.transparent and "NONE" or c.bg.inset
  local bg_elevated = opts.transparent and "NONE" or c.bg.elevated
  local visual = p.selection
  local cursorline = is_dark and blend(p.selection, p.bg, 0.36) or blend(p.selection, p.bg, 0.62)
  local hover = is_dark and blend(p.selection, p.bg, 0.58) or blend(p.selection, p.bg, 0.78)
  local search = is_dark and blend(p.green, p.bg, 0.35) or blend(p.green, p.bg, 0.18)
  local incsearch = is_dark and p.orange or blend(p.orange, p.bg, 0.34)
  local diff_add = blend(c.states.success, c.bg.editor, is_dark and 0.18 or 0.12)
  local diff_change = blend(c.states.warn, c.bg.editor, is_dark and 0.20 or 0.14)
  local diff_delete = blend(c.states.danger, c.bg.editor, is_dark and 0.18 or 0.12)
  local diff_text = blend(c.states.warn, c.bg.editor, is_dark and 0.36 or 0.22)

  set_catppuccin_groups(c, opts, bg_editor)

  -- Core editor UI
  set("Normal", { fg = c.fg.base, bg = bg_editor })
  set("NormalNC", { fg = c.fg.base, bg = bg_editor })
  set("NormalFloat", { fg = c.fg.base, bg = bg_elevated })
  set("FloatBorder", { fg = c.border.elevated, bg = bg_elevated })
  set("FloatTitle", { fg = c.fg.base, bg = bg_elevated, bold = opts.bold })
  set("EndOfBuffer", { fg = bg_editor, bg = bg_editor })
  set("SignColumn", { fg = c.fg.fg3, bg = bg_editor })
  set("FoldColumn", { fg = c.fg.fg3, bg = bg_editor })
  set("LineNr", { fg = c.fg.fg3, bg = bg_editor })
  set("LineNrAbove", { fg = c.fg.fg4, bg = bg_editor })
  set("LineNrBelow", { fg = c.fg.fg4, bg = bg_editor })
  set("CursorLineNr", { fg = c.states.warn, bg = cursorline, bold = opts.bold })
  set("CursorLine", { bg = cursorline })
  set("CursorColumn", { bg = cursorline })
  set("ColorColumn", { bg = bg_window })
  set("Conceal", { fg = c.states.info, bg = bg_editor })
  set("Cursor", { fg = p.bg, bg = c.accent.primary })
  set("lCursor", { fg = p.bg, bg = c.accent.primary })
  set("CursorIM", { fg = p.bg, bg = c.accent.primary })
  set("TermCursor", { fg = p.bg, bg = c.accent.primary })
  set("TermCursorNC", { fg = c.fg.fg3, bg = c.border.editor })
  set("Visual", { bg = visual })
  set("VisualNOS", { bg = visual })
  set("Search", { fg = p.bg, bg = search })
  set("IncSearch", { fg = p.bg, bg = incsearch })
  set("CurSearch", { fg = p.bg, bg = incsearch })
  set("Substitute", { fg = p.bg, bg = c.states.warn })
  set("MatchParen", { fg = c.states.success, underline = opts.underline, bold = opts.bold })
  set("Directory", { fg = c.accent.primary, bold = opts.bold })
  set("Title", { fg = c.states.success, bold = opts.bold })
  set("ErrorMsg", { fg = p.fg, bg = c.states.danger })
  set("WarningMsg", { fg = p.bg, bg = c.states.warn })
  set("MoreMsg", { fg = c.fg.base, bold = opts.bold })
  set("ModeMsg", { fg = c.fg.fg2 })
  set("Question", { fg = c.fg.base, bold = opts.bold })
  set("NonText", { fg = c.fg.fg4 })
  set("SpecialKey", { fg = c.states.danger })
  set("Whitespace", { fg = c.border.indent_guide })
  set("Folded", { fg = c.fg.fg2, bg = bg_window })
  set("QuickFixLine", { fg = c.fg.base, bg = visual })
  set("WinSeparator", { fg = c.border.window, bg = bg_editor })
  set("VertSplit", { fg = c.border.window, bg = bg_editor })
  set("StatusLine", { fg = c.fg.base, bg = c.bg.lighter, bold = opts.bold })
  set("StatusLineNC", { fg = c.fg.fg3, bg = bg_window })
  set("StatusLineTerm", { fg = c.fg.base, bg = c.bg.lighter, bold = opts.bold })
  set("StatusLineTermNC", { fg = c.fg.fg3, bg = bg_window })
  set("WinBar", { fg = c.fg.fg2, bg = bg_editor })
  set("WinBarNC", { fg = c.fg.fg3, bg = bg_editor })
  set("TabLine", { fg = c.fg.fg2, bg = bg_window })
  set("TabLineSel", { fg = c.fg.base, bg = bg_editor, bold = opts.bold })
  set("TabLineFill", { bg = bg_window })
  set("Pmenu", { fg = c.fg.base, bg = bg_inset })
  set("PmenuSel", { fg = c.fg.base, bg = visual })
  set("PmenuKind", { fg = s.type, bg = bg_inset })
  set("PmenuKindSel", { fg = s.type, bg = visual })
  set("PmenuExtra", { fg = c.fg.fg3, bg = bg_inset })
  set("PmenuExtraSel", { fg = c.fg.fg2, bg = visual })
  set("PmenuSbar", { bg = bg_window })
  set("PmenuThumb", { bg = c.fg.fg4 })
  set("PmenuMatch", { fg = c.states.info, bg = bg_inset, bold = opts.bold })
  set("PmenuMatchSel", { fg = c.states.info, bg = visual, bold = opts.bold })
  set("WildMenu", { fg = p.bg, bg = c.accent.primary, bold = opts.bold })
  set("MsgArea", { fg = c.fg.base, bg = bg_editor })
  set("MsgSeparator", { fg = c.border.window, bg = bg_editor })

  -- Diffs, diagnostics, and spelling
  set("DiffAdd", { fg = c.states.success, bg = diff_add })
  set("DiffChange", { fg = c.states.warn, bg = diff_change })
  set("DiffDelete", { fg = c.states.danger, bg = diff_delete })
  set("DiffText", { fg = p.bg, bg = diff_text })
  set("Added", { fg = c.states.success })
  set("Changed", { fg = c.states.warn })
  set("Removed", { fg = c.states.danger })
  set("DiagnosticError", { fg = c.states.danger })
  set("DiagnosticWarn", { fg = c.states.warn })
  set("DiagnosticInfo", { fg = c.states.info })
  set("DiagnosticHint", { fg = c.states.info })
  set("DiagnosticOk", { fg = c.states.success })
  set("DiagnosticVirtualTextError", { fg = c.states.danger, bg = blend(c.states.danger, c.bg.editor, 0.12) })
  set("DiagnosticVirtualTextWarn", { fg = c.states.warn, bg = blend(c.states.warn, c.bg.editor, 0.12) })
  set("DiagnosticVirtualTextInfo", { fg = c.states.info, bg = blend(c.states.info, c.bg.editor, 0.12) })
  set("DiagnosticVirtualTextHint", { fg = c.states.info, bg = blend(c.states.info, c.bg.editor, 0.12) })
  set("DiagnosticUnderlineError", { sp = c.states.danger, undercurl = opts.undercurl })
  set("DiagnosticUnderlineWarn", { sp = c.states.warn, undercurl = opts.undercurl })
  set("DiagnosticUnderlineInfo", { sp = c.states.info, undercurl = opts.undercurl })
  set("DiagnosticUnderlineHint", { sp = c.states.info, undercurl = opts.undercurl })
  set("DiagnosticFloatingError", { fg = c.states.danger, bg = bg_elevated })
  set("DiagnosticFloatingWarn", { fg = c.states.warn, bg = bg_elevated })
  set("DiagnosticFloatingInfo", { fg = c.states.info, bg = bg_elevated })
  set("DiagnosticFloatingHint", { fg = c.states.info, bg = bg_elevated })
  set("DiagnosticSignError", { fg = c.states.danger, bg = bg_editor })
  set("DiagnosticSignWarn", { fg = c.states.warn, bg = bg_editor })
  set("DiagnosticSignInfo", { fg = c.states.info, bg = bg_editor })
  set("DiagnosticSignHint", { fg = c.states.info, bg = bg_editor })
  set("SpellBad", { sp = c.states.danger, undercurl = opts.undercurl })
  set("SpellLocal", { sp = c.states.warn, undercurl = opts.undercurl })
  set("SpellCap", { sp = c.states.info, undercurl = opts.undercurl })
  set("SpellRare", { sp = c.states.info, undercurl = opts.undercurl })

  -- Vim syntax groups
  set("Comment", { fg = s.comment, italic = opts.italic_comments })
  set("Constant", { fg = s.constant })
  set("String", { fg = s.string })
  set("Character", { fg = s.keyword })
  set("Number", { fg = s.number })
  set("Boolean", { fg = s.number })
  set("Float", { fg = s.number })
  set("Identifier", { fg = s.variable })
  set("Function", { fg = s.func })
  set("Interface", { fg = s.interface })
  set("Statement", { fg = s.keyword })
  set("Conditional", { fg = s.keyword })
  set("Repeat", { fg = s.keyword })
  set("Label", { fg = s.keyword })
  set("Operator", { fg = s.operator })
  set("Keyword", { fg = s.keyword })
  set("Exception", { fg = s.keyword })
  set("PreProc", { fg = s.preproc })
  set("Include", { fg = s.preproc })
  set("Define", { fg = s.macro })
  set("Macro", { fg = s.macro })
  set("PreCondit", { fg = s.preproc })
  set("Type", { fg = s.type, italic = opts.italic })
  set("StorageClass", { fg = s.keyword })
  set("Structure", { fg = s.type })
  set("Typedef", { fg = s.type })
  set("Special", { fg = s.keyword })
  set("SpecialChar", { fg = s.escape })
  set("Tag", { fg = s.tag })
  set("Delimiter", { fg = s.punctuation })
  set("SpecialComment", { fg = s.type, italic = opts.italic })
  set("Debug", { fg = s.constant })
  set("Underlined", { fg = c.accent.link, underline = opts.underline })
  set("Ignore", { fg = c.fg.fg4 })
  set("Error", { fg = c.states.danger })
  set("Todo", { fg = p.bg, bg = c.states.info, bold = opts.bold })
  set("Namespace", { fg = s.namespace })

  -- Tree-sitter captures
  link("@comment", "Comment")
  link("@comment.documentation", "Comment")
  set("@comment.error", { fg = c.states.danger })
  set("@comment.warning", { fg = c.states.warn })
  set("@comment.todo", { fg = c.states.info, bold = opts.bold })
  set("@comment.note", { fg = c.states.info })
  set("@variable", { fg = s.variable })
  set("@variable.builtin", { fg = s.constant, italic = opts.italic })
  set("@variable.parameter", { fg = s.parameter, italic = opts.italic })
  set("@variable.member", { fg = s.property })
  set("@constant", { fg = s.constant })
  set("@constant.builtin", { fg = s.constant })
  set("@constant.macro", { fg = s.macro })
  set("@module", { fg = s.namespace })
  set("@module.builtin", { fg = s.keyword })
  set("@label", { fg = s.constant, italic = opts.italic })
  link("@string", "String")
  set("@string.documentation", { fg = s.string })
  set("@string.regexp", { fg = s.regexp })
  set("@string.escape", { fg = s.escape })
  set("@string.special", { fg = s.escape })
  set("@string.special.symbol", { fg = s.constant })
  set("@string.special.url", { fg = c.accent.link, underline = opts.underline })
  set("@character", { fg = s.keyword })
  set("@character.special", { fg = s.escape })
  link("@number", "Number")
  link("@boolean", "Boolean")
  link("@float", "Float")
  set("@type", { fg = s.type, italic = opts.italic })
  set("@type.builtin", { fg = s.keyword })
  set("@type.definition", { fg = s.type })
  set("@attribute", { fg = s.decorator, italic = opts.italic })
  set("@property", { fg = s.property })
  set("@function", { fg = s.func })
  set("@function.builtin", { fg = s.constant })
  set("@function.call", { fg = s.func })
  set("@function.macro", { fg = s.macro })
  set("@function.method", { fg = s.method })
  set("@function.method.call", { fg = s.method })
  set("@constructor", { fg = s.type })
  link("@operator", "Operator")
  link("@keyword", "Keyword")
  set("@keyword.coroutine", { fg = s.keyword })
  set("@keyword.function", { fg = s.keyword })
  set("@keyword.operator", { fg = s.operator })
  set("@keyword.import", { fg = s.keyword })
  set("@keyword.type", { fg = s.keyword })
  set("@keyword.modifier", { fg = s.keyword })
  set("@keyword.repeat", { fg = s.keyword })
  set("@keyword.return", { fg = s.keyword })
  set("@keyword.debug", { fg = s.keyword })
  set("@keyword.exception", { fg = s.keyword })
  set("@keyword.conditional", { fg = s.keyword })
  set("@keyword.conditional.ternary", { fg = s.keyword })
  set("@keyword.directive", { fg = s.preproc })
  set("@punctuation.delimiter", { fg = s.punctuation })
  set("@punctuation.bracket", { fg = s.punctuation })
  set("@punctuation.special", { fg = s.keyword })
  set("@tag", { fg = s.tag })
  set("@tag.builtin", { fg = s.tag })
  set("@tag.attribute", { fg = s.attribute, italic = opts.italic })
  set("@tag.delimiter", { fg = s.punctuation })
  set("@markup.heading", { fg = s.string, bold = opts.bold })
  set("@markup.strong", { fg = s.parameter, bold = opts.bold })
  set("@markup.italic", { fg = s.string, italic = opts.italic })
  set("@markup.strikethrough", { strikethrough = opts.strikethrough })
  set("@markup.underline", { underline = opts.underline })
  set("@markup.link", { fg = c.accent.link })
  set("@markup.link.label", { fg = s.keyword })
  set("@markup.link.url", { fg = c.accent.link, underline = opts.underline })
  set("@markup.raw", { fg = s.string })
  set("@markup.list", { fg = s.keyword })
  set("@markup.quote", { fg = s.type })
  set("@diff.plus", { fg = c.states.success })
  set("@diff.minus", { fg = c.states.danger })
  set("@diff.delta", { fg = c.states.warn })
  link("@namespace", "@module")
  link("@field", "@variable.member")
  link("@method", "@function.method")
  link("@method.call", "@function.method.call")
  link("@parameter", "@variable.parameter")
  link("@text", "CatppuccinFg")
  link("@text.strong", "CatppuccinFgBold")
  link("@text.emphasis", "CatppuccinFgItalic")
  link("@text.underline", "Underlined")
  link("@text.title", "CatppuccinYellow")
  link("@text.literal", "CatppuccinYellow")
  link("@text.uri", "CatppuccinLink")
  link("@text.diff.add", "DiffAdd")
  link("@text.diff.delete", "DiffDelete")

  -- Deprecated nvim-treesitter names
  link("TSPunctSpecial", "Special")
  link("TSConstMacro", "Macro")
  link("TSStringEscape", "Character")
  link("TSSymbol", "CatppuccinPurple")
  set("TSAnnotation", { fg = s.decorator, italic = opts.italic })
  set("TSAttribute", { fg = s.attribute, italic = opts.italic })
  link("TSFuncBuiltin", "CatppuccinCyan")
  link("TSFuncMacro", "Macro")
  link("TSParameter", "CatppuccinOrangeItalic")
  link("TSParameterReference", "CatppuccinOrange")
  link("TSField", "CatppuccinOrange")
  link("TSConstructor", "CatppuccinCyan")
  link("TSLabel", "CatppuccinPurpleItalic")
  link("TSVariableBuiltin", "CatppuccinPurpleItalic")
  link("TSStrong", "CatppuccinFgBold")
  link("TSEmphasis", "CatppuccinFgItalic")
  link("TSUnderline", "Underlined")
  link("TSTitle", "CatppuccinYellow")
  link("TSLiteral", "CatppuccinYellow")
  link("TSURI", "CatppuccinLink")
  link("TSTagAttribute", "CatppuccinGreenItalic")

  local function set_lang_captures(langs, groups)
    for _, lang in ipairs(langs) do
      for _, group in ipairs(groups) do
        set(group[1] .. "." .. lang, group[2])
      end
    end
  end

  local common_symbol_captures = {
    { "@variable", { fg = s.variable } },
    { "@variable.member", { fg = s.property } },
    { "@variable.parameter", { fg = s.parameter, italic = opts.italic } },
    { "@field", { fg = s.property } },
    { "@property", { fg = s.property } },
    { "@function.method", { fg = s.method } },
    { "@function.method.call", { fg = s.method } },
    { "@module", { fg = s.namespace } },
    { "@namespace", { fg = s.namespace } },
    { "@type", { fg = s.type, italic = opts.italic } },
    { "@type.builtin", { fg = s.type } },
    { "@type.definition", { fg = s.type } },
    { "@constructor", { fg = s.type } },
    { "@attribute", { fg = s.decorator, italic = opts.italic } },
  }

  set_lang_captures({
    "bash",
    "cpp",
    "go",
    "python",
    "ruby",
    "rust",
    "sh",
    "zig",
  }, common_symbol_captures)

  -- JS/TS parsers often tag uppercase or const-style bindings as constants.
  -- Keep normal bindings neutral and reserve constant colors for narrower captures.
  set_lang_captures({ "javascript", "typescript", "tsx" }, {
    { "@variable", { fg = s.variable } },
    { "@constant", { fg = s.interface } },
    { "@constant.builtin", { fg = s.constant } },
    { "@constant.macro", { fg = s.macro } },
    { "@variable.member", { fg = s.property } },
    { "@property", { fg = s.property } },
    { "@function.method", { fg = s.method } },
    { "@function.method.call", { fg = s.method } },
    { "@constructor", { fg = s.type } },
    { "@tag.attribute", { fg = s.attribute, italic = opts.italic } },
  })

  set_lang_captures({ "bash", "sh" }, {
    { "@variable", { fg = s.parameter } },
    { "@variable.parameter", { fg = s.parameter, italic = opts.italic } },
    { "@variable.builtin", { fg = s.constant, italic = opts.italic } },
    { "@constant", { fg = s.constant } },
    { "@function.call", { fg = s.func } },
    { "@function.builtin", { fg = s.constant } },
    { "@keyword.directive", { fg = s.preproc } },
  })

  set_lang_captures({ "cpp" }, {
    { "@constant", { fg = s.constant } },
    { "@constant.builtin", { fg = s.constant } },
    { "@constant.macro", { fg = s.macro } },
    { "@function.macro", { fg = s.macro } },
    { "@keyword.directive", { fg = s.preproc } },
    { "@keyword.directive.define", { fg = s.macro } },
    { "@variable.builtin", { fg = s.constant, italic = opts.italic } },
  })

  set_lang_captures({ "go" }, {
    { "@constant", { fg = s.constant } },
    { "@constant.builtin", { fg = s.constant } },
    { "@function.builtin", { fg = s.constant } },
    { "@variable.builtin", { fg = s.constant } },
  })

  set_lang_captures({ "python" }, {
    { "@constant", { fg = s.constant } },
    { "@constant.builtin", { fg = s.constant } },
    { "@function.builtin", { fg = s.constant } },
    { "@variable.builtin", { fg = s.parameter, italic = opts.italic } },
  })

  set_lang_captures({ "ruby" }, {
    { "@constant", { fg = s.constant } },
    { "@constant.builtin", { fg = s.constant } },
    { "@variable.builtin", { fg = s.constant, italic = opts.italic } },
  })

  set_lang_captures({ "rust" }, {
    { "@constant", { fg = s.constant } },
    { "@constant.builtin", { fg = s.constant } },
    { "@constant.macro", { fg = s.macro } },
    { "@function.macro", { fg = s.macro } },
    { "@label", { fg = s.parameter, italic = opts.italic } },
    { "@variable.builtin", { fg = s.parameter, italic = opts.italic } },
  })

  set_lang_captures({ "zig" }, {
    { "@constant", { fg = s.constant } },
    { "@constant.builtin", { fg = s.constant } },
    { "@function.builtin", { fg = s.decorator, italic = opts.italic } },
    { "@variable.builtin", { fg = s.constant } },
  })

  -- LSP semantic tokens
  link("@lsp.type.comment", "@comment")
  link("@lsp.type.string", "@string")
  link("@lsp.type.number", "@number")
  set("@lsp.type.regexp", { fg = s.regexp })
  link("@lsp.type.keyword", "@keyword")
  -- set("@lsp.type.variable", { fg = s.variable })
  set("@lsp.type.parameter", { fg = s.parameter, italic = opts.italic })
  set("@lsp.type.property", { fg = s.property })
  set("@lsp.type.function", { fg = s.func })
  set("@lsp.type.method", { fg = s.method })
  set("@lsp.type.type", { fg = s.type, italic = opts.italic })
  set("@lsp.type.class", { fg = s.type })
  set("@lsp.type.struct", { fg = s.type })
  set("@lsp.type.interface", { fg = s.interface })
  set("@lsp.type.enum", { fg = s.enum })
  set("@lsp.type.enumMember", { fg = s.enum_member })
  set("@lsp.type.namespace", { fg = s.namespace })
  set("@lsp.type.decorator", { fg = s.decorator })
  set("@lsp.type.macro", { fg = s.macro })
  set("@lsp.type.typeParameter", { fg = s.interface })
  set("@lsp.mod.defaultLibrary", { fg = s.constant, italic = opts.italic })
  -- set("@lsp.mod.readonly", { fg = s.constant })
  set("@lsp.typemod.variable.defaultLibrary", { fg = s.constant, italic = opts.italic })
  -- set("@lsp.typemod.variable.readonly", { fg = s.constant })
  set("@lsp.typemod.function.defaultLibrary", { fg = s.func })
  set("@lsp.typemod.method.defaultLibrary", { fg = s.method })
  set("@lsp.typemod.function", { fg = s.func })

  local function set_lsp_ft_groups(fts, groups)
    for _, ft in ipairs(fts) do
      for _, group in ipairs(groups) do
        set(group[1] .. "." .. ft, group[2])
      end
    end
  end

  local common_lsp_symbol_groups = {
    { "@lsp.type.variable", { fg = s.variable } },
    { "@lsp.type.parameter", { fg = s.parameter, italic = opts.italic } },
    { "@lsp.type.property", { fg = s.property } },
    { "@lsp.type.method", { fg = s.method } },
    { "@lsp.type.function", { fg = s.func } },
    { "@lsp.type.type", { fg = s.type, italic = opts.italic } },
    { "@lsp.type.class", { fg = s.type } },
    { "@lsp.type.struct", { fg = s.type } },
    { "@lsp.type.interface", { fg = s.interface } },
    { "@lsp.type.enum", { fg = s.enum } },
    { "@lsp.type.enumMember", { fg = s.enum_member } },
    { "@lsp.type.namespace", { fg = s.namespace } },
    { "@lsp.type.decorator", { fg = s.decorator } },
    { "@lsp.type.macro", { fg = s.macro } },
    { "@lsp.type.typeParameter", { fg = s.interface } },
    { "@lsp.typemod.parameter.readonly", { fg = s.parameter, italic = opts.italic } },
    { "@lsp.typemod.property.readonly", { fg = s.property } },
    { "@lsp.typemod.enumMember.readonly", { fg = s.enum_member } },
    { "@lsp.typemod.variable.defaultLibrary", { fg = s.constant, italic = opts.italic } },
    { "@lsp.typemod.function.defaultLibrary", { fg = s.func } },
    { "@lsp.typemod.method.defaultLibrary", { fg = s.method } },
  }

  set_lsp_ft_groups({
    "bash",
    "cpp",
    "go",
    "python",
    "ruby",
    "rust",
    "sh",
    "zig",
  }, common_lsp_symbol_groups)

  set_lsp_ft_groups({ "javascript", "javascriptreact", "typescript", "typescriptreact" }, {
    -- { "@lsp.type.variable", { fg = s.type } },
    -- { "@lsp.typemod.parameter.readonly", { fg = s.parameter, italic = opts.italic } },
    -- { "@lsp.typemod.property.readonly", { fg = s.property } },
    -- { "@lsp.typemod.enumMember.readonly", { fg = s.enum_member } },
    -- { "@lsp.typemod.variable.readonly", { fg = s.variable } },
    -- { "@lsp.typemod.variable.defaultLibrary", { fg = s.constant, italic = opts.italic } },
  })

  set_lsp_ft_groups({ "cpp", "rust", "zig" }, {
    { "@lsp.typemod.variable.readonly", { fg = s.variable } },
  })

  set_lsp_ft_groups({ "bash", "sh" }, {
    { "@lsp.type.variable", { fg = s.parameter } },
    { "@lsp.typemod.variable.readonly", { fg = s.constant } },
  })

  set_lsp_ft_groups({ "go", "python", "ruby" }, {
    { "@lsp.typemod.variable.readonly", { fg = s.constant } },
  })

  set_lsp_ft_groups({ "cpp" }, {
    { "@lsp.type.concept", { fg = s.interface } },
    { "@lsp.type.dependent", { fg = s.interface } },
  })

  set_lsp_ft_groups({ "go" }, {
    { "@lsp.type.member", { fg = s.property } },
    { "@lsp.type.package", { fg = s.namespace } },
  })

  set_lsp_ft_groups({ "python" }, {
    { "@lsp.type.clsParameter", { fg = s.parameter, italic = opts.italic } },
    { "@lsp.type.selfParameter", { fg = s.parameter, italic = opts.italic } },
  })

  set_lsp_ft_groups({ "rust" }, {
    { "@lsp.type.lifetime", { fg = s.parameter, italic = opts.italic } },
    { "@lsp.type.selfKeyword", { fg = s.parameter, italic = opts.italic } },
    { "@lsp.typemod.variable.mutable", { fg = s.variable } },
    { "@lsp.typemod.variable.static", { fg = s.constant } },
    { "@lsp.mod.attribute", { fg = s.decorator, italic = opts.italic } },
  })

  link("LspReferenceText", "CatppuccinSelection")
  link("LspReferenceRead", "CatppuccinSelection")
  link("LspReferenceWrite", "CatppuccinSelection")
  link("LspInlayHint", "CatppuccinInlayHint")
  link("LspDiagnosticsDefaultInformation", "DiagnosticInfo")
  link("LspDiagnosticsDefaultHint", "DiagnosticHint")
  link("LspDiagnosticsDefaultError", "DiagnosticError")
  link("LspDiagnosticsDefaultWarning", "DiagnosticWarn")
  link("LspDiagnosticsUnderlineError", "DiagnosticUnderlineError")
  link("LspDiagnosticsUnderlineHint", "DiagnosticUnderlineHint")
  link("LspDiagnosticsUnderlineInformation", "DiagnosticUnderlineInfo")
  link("LspDiagnosticsUnderlineWarning", "DiagnosticUnderlineWarn")

  -- Indent guides
  set("IblIndent", { fg = c.border.indent_guide })
  set("IblScope", { fg = c.border.indent_guide_active })
  set("IndentBlanklineChar", { fg = c.border.indent_guide })
  set("IndentBlanklineContextChar", { fg = c.border.indent_guide_active })
  set("SnacksIndent", { fg = c.border.indent_guide })
  set("SnacksIndentScope", { fg = c.border.indent_guide_active })
  set("MiniIndentscopeSymbol", { fg = c.border.indent_guide_active })

  -- Completion
  set("CmpBorder", { fg = c.border.elevated, bg = bg_elevated })
  set("CmpItemAbbr", { fg = c.fg.base })
  set("CmpItemAbbrDeprecated", { fg = c.fg.fg4, strikethrough = opts.strikethrough })
  set("CmpItemAbbrMatch", { fg = c.states.info, bold = opts.bold })
  set("CmpItemAbbrMatchFuzzy", { fg = c.states.info, bold = opts.bold })
  set("CmpItemKind", { fg = s.type })
  set("CmpItemMenu", { fg = c.fg.fg3 })
  set("CmpItemKindFunction", { fg = s.func })
  set("CmpItemKindMethod", { fg = s.method })
  set("CmpItemKindConstructor", { fg = s.type })
  set("CmpItemKindClass", { fg = s.type })
  set("CmpItemKindInterface", { fg = s.interface })
  set("CmpItemKindModule", { fg = s.namespace })
  set("CmpItemKindProperty", { fg = s.property })
  set("CmpItemKindField", { fg = s.property })
  set("CmpItemKindVariable", { fg = s.variable })
  set("CmpItemKindConstant", { fg = s.constant })
  set("CmpItemKindKeyword", { fg = s.keyword })
  set("CmpItemKindSnippet", { fg = s.decorator })
  set("CmpItemKindString", { fg = s.string })
  set("CmpItemKindNumber", { fg = s.number })
  set("CmpItemKindBoolean", { fg = s.number })
  set("CmpItemKindEnum", { fg = s.enum })
  set("CmpItemKindEnumMember", { fg = s.enum_member })
  set("CmpItemKindOperator", { fg = s.operator })
  link("BlinkCmpMenu", "Pmenu")
  link("BlinkCmpMenuBorder", "FloatBorder")
  link("BlinkCmpMenuSelection", "PmenuSel")
  link("BlinkCmpDoc", "NormalFloat")
  link("BlinkCmpDocBorder", "FloatBorder")
  link("BlinkCmpSignatureHelp", "NormalFloat")
  link("BlinkCmpSignatureHelpBorder", "FloatBorder")
  link("BlinkCmpLabelMatch", "CmpItemAbbrMatch")
  link("BlinkCmpKind", "CmpItemKind")
  set("BlinkCmpLabel", { fg = c.fg.base })
  set("BlinkCmpLabelDescription", { fg = c.fg.fg3 })
  set("BlinkCmpLabelDetail", { fg = c.fg.fg3 })
  set("BlinkCmpLabelDeprecated", { fg = c.fg.fg4, strikethrough = opts.strikethrough })
  set("BlinkCmpSource", { fg = c.fg.fg3 })
  set("BlinkCmpGhostText", { fg = c.fg.fg4, italic = opts.italic })
  set("BlinkCmpDocSeparator", { fg = c.border.elevated })
  set("BlinkCmpDocCursorLine", { bg = visual })
  set("BlinkCmpSignatureHelpActiveParameter", { fg = s.parameter, bold = opts.bold })
  set("BlinkCmpScrollBarGutter", { bg = bg_window })
  set("BlinkCmpScrollBarThumb", { bg = c.fg.fg4 })
  set("BlinkCmpItemIdx", { fg = c.fg.fg4 })

  -- Telescope and fzf-lua
  set("TelescopeNormal", { fg = c.fg.base, bg = bg_elevated })
  set("TelescopeBorder", { fg = c.border.elevated, bg = bg_elevated })
  set("TelescopePromptNormal", { fg = c.fg.base, bg = bg_inset })
  set("TelescopePromptBorder", { fg = c.border.inset, bg = bg_inset })
  set("TelescopePromptTitle", { fg = p.bg, bg = c.accent.primary, bold = opts.bold })
  set("TelescopePreviewTitle", { fg = p.bg, bg = c.states.success, bold = opts.bold })
  set("TelescopeResultsTitle", { fg = p.bg, bg = c.fg.fg3, bold = opts.bold })
  set("TelescopeSelection", { fg = c.fg.base, bg = visual })
  set("TelescopeMatching", { fg = c.states.info, bold = opts.bold })
  set("FzfLuaNormal", { fg = c.fg.base, bg = bg_elevated })
  set("FzfLuaBorder", { fg = c.border.elevated, bg = bg_elevated })
  set("FzfLuaTitle", { fg = p.bg, bg = c.accent.primary, bold = opts.bold })
  set("FzfLuaPreviewNormal", { fg = c.fg.base, bg = bg_editor })
  set("FzfLuaPreviewBorder", { fg = c.border.elevated, bg = bg_editor })
  set("FzfLuaPreviewTitle", { fg = p.bg, bg = c.states.success, bold = opts.bold })
  set("FzfLuaCursor", { fg = p.bg, bg = c.accent.primary })
  set("FzfLuaCursorLine", { fg = c.fg.base, bg = visual })
  set("FzfLuaCursorLineNr", { fg = c.states.warn, bg = visual })
  set("FzfLuaSearch", { fg = c.states.info, bold = opts.bold })
  set("FzfLuaHeaderBind", { fg = s.keyword })
  set("FzfLuaHeaderText", { fg = c.fg.fg2 })
  set("FzfLuaPathColNr", { fg = c.fg.fg4 })
  set("FzfLuaPathLineNr", { fg = c.fg.fg4 })
  set("FzfLuaDirIcon", { fg = c.accent.primary })
  set("FzfLuaDirPart", { fg = c.fg.fg3 })
  set("FzfLuaFilePart", { fg = c.fg.base })
  set("FzfLuaBufName", { fg = c.accent.primary })
  set("FzfLuaBufId", { fg = c.fg.fg4 })
  set("FzfLuaBufNr", { fg = c.fg.fg4 })
  set("FzfLuaBufLineNr", { fg = c.fg.fg4 })
  set("FzfLuaBufFlagCur", { fg = c.states.success })
  set("FzfLuaBufFlagAlt", { fg = c.states.warn })
  set("FzfLuaTabTitle", { fg = c.fg.base, bold = opts.bold })
  set("FzfLuaTabMarker", { fg = c.states.success })
  set("FzfLuaLivePrompt", { fg = c.accent.primary })
  set("FzfLuaLiveSym", { fg = c.states.warn })
  set("FzfLuaHelpNormal", { fg = c.fg.base, bg = bg_elevated })
  set("FzfLuaHelpBorder", { fg = c.border.elevated, bg = bg_elevated })
  set("FzfLuaBackdrop", { bg = bg_window })
  set("FzfLuaFzfNormal", { fg = c.fg.base, bg = bg_elevated })
  set("FzfLuaFzfBorder", { fg = c.border.elevated, bg = bg_elevated })
  set("FzfLuaFzfCursorLine", { fg = c.fg.base, bg = visual })
  set("FzfLuaFzfMatch", { fg = c.states.info, bold = opts.bold })
  set("FzfLuaFzfPrompt", { fg = c.accent.primary })
  set("FzfLuaFzfQuery", { fg = c.fg.base })
  set("FzfLuaFzfPointer", { fg = c.states.warn })
  set("FzfLuaFzfMarker", { fg = c.states.success })
  set("FzfLuaFzfSpinner", { fg = c.states.warn })
  set("FzfLuaFzfInfo", { fg = c.fg.fg3 })
  set("FzfLuaFzfHeader", { fg = c.fg.fg2 })
  set("FzfLuaFzfGutter", { bg = bg_elevated })
  set("FzfLuaFzfScrollbar", { fg = c.fg.fg4 })
  set("FzfLuaFzfSeparator", { fg = c.border.elevated })
  set("FzfLuaScrollBorderEmpty", { fg = c.border.elevated })
  set("FzfLuaScrollBorderFull", { fg = c.accent.primary })
  set("FzfLuaScrollFloatEmpty", { fg = c.border.elevated })
  set("FzfLuaScrollFloatFull", { fg = c.accent.primary })

  -- LazyVim, Lazy, Mason, WhichKey, Snacks
  set("LazyNormal", { fg = c.fg.base, bg = bg_elevated })
  set("LazyBackdrop", { bg = bg_window })
  set("LazyButton", { fg = c.fg.fg2, bg = bg_inset })
  set("LazyButtonActive", { fg = c.fg.base, bg = visual })
  set("LazySpecial", { fg = c.accent.primary })
  set("LazyH1", { fg = p.bg, bg = c.accent.primary, bold = opts.bold })
  set("LazyH2", { fg = c.accent.primary, bold = opts.bold })
  set("LazyCommit", { fg = s.string })
  set("LazyCommitIssue", { fg = s.decorator })
  set("LazyCommitScope", { fg = s.namespace })
  set("LazyCommitType", { fg = s.keyword })
  set("LazyDir", { fg = c.accent.primary })
  set("LazyUrl", { fg = c.accent.link, underline = opts.underline })
  set("LazyLocal", { fg = c.states.success })
  set("LazyNoCond", { fg = c.states.warn })
  set("LazyProp", { fg = c.fg.fg3 })
  set("LazyValue", { fg = s.string })
  set("LazyDimmed", { fg = c.fg.fg4 })
  set("LazyComment", { fg = s.comment })
  set("LazyBold", { bold = opts.bold })
  set("LazyItalic", { italic = opts.italic })
  set("LazyReasonCmd", { fg = s.func })
  set("LazyReasonEvent", { fg = s.keyword })
  set("LazyReasonFt", { fg = s.type })
  set("LazyReasonImport", { fg = s.namespace })
  set("LazyReasonKeys", { fg = s.decorator })
  set("LazyReasonPlugin", { fg = c.accent.primary })
  set("LazyReasonRequire", { fg = s.constant })
  set("LazyReasonRuntime", { fg = s.operator })
  set("LazyReasonSource", { fg = s.string })
  set("LazyReasonStart", { fg = c.states.success })
  set("LazyProgressDone", { fg = c.accent.primary })
  set("LazyProgressTodo", { fg = c.border.indent_guide })
  set("LazyTaskOutput", { fg = c.fg.fg2 })
  set("LazyError", { fg = c.states.danger })
  set("LazyWarning", { fg = c.states.warn })
  set("LazyInfo", { fg = c.states.info })
  set("MasonNormal", { fg = c.fg.base, bg = bg_elevated })
  set("MasonHeader", { fg = p.bg, bg = c.accent.primary, bold = opts.bold })
  set("MasonHeaderSecondary", { fg = p.bg, bg = c.states.success, bold = opts.bold })
  set("MasonHeading", { fg = c.fg.base, bold = opts.bold })
  set("MasonHighlight", { fg = c.accent.primary })
  set("MasonHighlightSecondary", { fg = c.states.success })
  set("MasonHighlightBlock", { fg = p.bg, bg = c.accent.primary })
  set("MasonHighlightBlockBold", { fg = p.bg, bg = c.accent.primary, bold = opts.bold })
  set("MasonHighlightBlockSecondary", { fg = p.bg, bg = c.states.success })
  set("MasonHighlightBlockBoldSecondary", { fg = p.bg, bg = c.states.success, bold = opts.bold })
  set("MasonMuted", { fg = c.fg.fg3 })
  set("MasonMutedBlock", { fg = c.fg.fg2, bg = bg_inset })
  set("MasonMutedBlockBold", { fg = c.fg.fg2, bg = bg_inset, bold = opts.bold })
  set("MasonError", { fg = c.states.danger })
  set("MasonWarning", { fg = c.states.warn })
  set("MasonLink", { fg = c.accent.link, underline = opts.underline })
  set("WhichKey", { fg = c.accent.primary })
  set("WhichKeyDesc", { fg = c.fg.base })
  set("WhichKeyGroup", { fg = s.keyword })
  set("WhichKeySeparator", { fg = c.fg.fg4 })
  set("WhichKeyValue", { fg = c.fg.fg3 })
  set("WhichKeyNormal", { fg = c.fg.base, bg = bg_elevated })
  set("WhichKeyBorder", { fg = c.border.elevated, bg = bg_elevated })
  set("WhichKeyTitle", { fg = p.bg, bg = c.accent.primary, bold = opts.bold })
  set("WhichKeyIcon", { fg = c.accent.primary })
  set("WhichKeyIconAzure", { fg = c.states.info })
  set("WhichKeyIconBlue", { fg = c.accent.primary })
  set("WhichKeyIconCyan", { fg = s.type })
  set("WhichKeyIconGreen", { fg = c.states.success })
  set("WhichKeyIconGrey", { fg = c.fg.fg3 })
  set("WhichKeyIconOrange", { fg = s.parameter })
  set("WhichKeyIconPurple", { fg = c.accent.primary })
  set("WhichKeyIconRed", { fg = c.states.danger })
  set("WhichKeyIconYellow", { fg = c.states.warn })
  for _, color in ipairs({ "Azure", "Blue", "Cyan", "Green", "Grey", "Orange", "Purple", "Red", "Yellow" }) do
    link("WhichKeyColor" .. color, "WhichKeyIcon" .. color)
  end
  set("SnacksNormal", { fg = c.fg.base, bg = bg_elevated })
  set("SnacksNormalNC", { fg = c.fg.fg2, bg = bg_elevated })
  set("SnacksWinBar", { fg = c.fg.base, bg = bg_elevated, bold = opts.bold })
  set("SnacksWinBarNC", { fg = c.fg.fg3, bg = bg_elevated })
  set("SnacksWinSeparator", { fg = c.border.elevated, bg = bg_elevated })
  set("SnacksTitle", { fg = p.bg, bg = c.accent.primary, bold = opts.bold })
  set("SnacksFooter", { fg = c.fg.fg3, bg = bg_elevated })
  set("SnacksFooterKey", { fg = c.states.warn, bg = bg_elevated })
  set("SnacksFooterDesc", { fg = c.fg.fg2, bg = bg_elevated })
  set("SnacksWinKey", { fg = c.states.warn })
  set("SnacksWinKeyDesc", { fg = c.fg.fg2 })
  set("SnacksWinKeySep", { fg = c.fg.fg4 })
  set("SnacksInput", { fg = c.fg.base, bg = bg_inset })
  set("SnacksInputNormal", { fg = c.fg.base, bg = bg_inset })
  set("SnacksInputBorder", { fg = c.border.inset, bg = bg_inset })
  set("SnacksInputTitle", { fg = c.accent.primary, bg = bg_inset, bold = opts.bold })
  set("SnacksInputIcon", { fg = c.accent.primary, bg = bg_inset })
  set("SnacksPicker", { fg = c.fg.base, bg = bg_elevated })
  set("SnacksPickerBox", { fg = c.fg.base, bg = bg_elevated })
  set("SnacksPickerBorder", { fg = c.border.elevated, bg = bg_elevated })
  set("SnacksPickerInput", { fg = c.fg.base, bg = bg_inset })
  set("SnacksPickerInputSearch", { fg = c.states.warn, bg = bg_inset })
  set("SnacksPickerList", { fg = c.fg.base, bg = bg_elevated })
  set("SnacksPickerPreview", { fg = c.fg.base, bg = bg_editor })
  set("SnacksPickerListCursorLine", { fg = c.fg.base, bg = visual })
  set("SnacksPickerPreviewCursorLine", { bg = cursorline })
  set("SnacksPickerPrompt", { fg = c.accent.primary })
  set("SnacksPickerMatch", { fg = c.states.info, bold = opts.bold })
  set("SnacksPickerSelected", { fg = c.states.success })
  set("SnacksPickerUnselected", { fg = c.fg.fg4 })
  set("SnacksPickerBold", { fg = c.fg.base, bold = opts.bold })
  set("SnacksPickerItalic", { fg = c.fg.fg2, italic = opts.italic })
  set("SnacksPickerDimmed", { fg = c.fg.fg4 })
  set("SnacksPickerComment", { fg = s.comment })
  set("SnacksPickerDelim", { fg = s.punctuation })
  set("SnacksPickerDesc", { fg = c.fg.fg2 })
  set("SnacksPickerDir", { fg = c.fg.fg3 })
  set("SnacksPickerDirectory", { fg = c.fg.fg3 })
  set("SnacksPickerFile", { fg = c.fg.base })
  set("SnacksPickerFileType", { fg = s.type })
  set("SnacksPickerIcon", { fg = c.accent.primary })
  set("SnacksPickerIconCategory", { fg = s.namespace })
  set("SnacksPickerIconName", { fg = s.type })
  set("SnacksPickerIconSource", { fg = c.fg.fg3 })
  set("SnacksPickerIdx", { fg = c.fg.fg4 })
  set("SnacksPickerKeymapLhs", { fg = c.states.warn })
  set("SnacksPickerKeymapMode", { fg = s.keyword })
  set("SnacksPickerKeymapRhs", { fg = c.fg.fg3 })
  set("SnacksPickerLabel", { fg = s.attribute })
  set("SnacksPickerLink", { fg = c.accent.link, underline = opts.underline })
  set("SnacksPickerLinkBroken", { fg = c.states.danger, underline = opts.underline })
  set("SnacksPickerPathHidden", { fg = c.fg.fg4 })
  set("SnacksPickerPathIgnored", { fg = c.fg.fg4 })
  set("SnacksPickerPickWin", { fg = p.bg, bg = c.states.warn, bold = opts.bold })
  set("SnacksPickerRegister", { fg = s.constant })
  set("SnacksPickerRow", { fg = c.fg.fg3 })
  set("SnacksPickerSearch", { fg = c.states.warn })
  set("SnacksPickerSpecial", { fg = s.decorator })
  set("SnacksPickerSpinner", { fg = c.states.warn })
  set("SnacksPickerToggle", { fg = c.states.success })
  set("SnacksPickerTotals", { fg = c.fg.fg3 })
  set("SnacksPickerTree", { fg = c.border.indent_guide })
  set("SnacksPickerGit", { fg = c.fg.fg3 })
  set("SnacksPickerGitAuthor", { fg = s.namespace })
  set("SnacksPickerGitBranch", { fg = c.accent.primary })
  set("SnacksPickerGitBranchCurrent", { fg = c.states.success })
  set("SnacksPickerGitCommit", { fg = s.string })
  set("SnacksPickerGitDate", { fg = c.fg.fg4 })
  set("SnacksPickerGitDetached", { fg = c.states.warn })
  set("SnacksPickerGitIssue", { fg = s.decorator })
  set("SnacksPickerGitMsg", { fg = c.fg.fg2 })
  set("SnacksPickerGitScope", { fg = s.namespace })
  set("SnacksPickerGitStatus", { fg = c.fg.fg3 })
  set("SnacksPickerGitStatusAdded", { fg = c.states.success })
  set("SnacksPickerGitStatusCopied", { fg = c.states.success })
  set("SnacksPickerGitStatusDeleted", { fg = c.states.danger })
  set("SnacksPickerGitStatusModified", { fg = c.states.warn })
  set("SnacksPickerGitStatusRenamed", { fg = c.states.warn })
  set("SnacksPickerGitStatusStaged", { fg = c.states.success })
  set("SnacksPickerGitStatusUnmerged", { fg = c.states.merge })
  set("SnacksPickerGitStatusUntracked", { fg = c.states.success })
  set("SnacksPickerUndoAdded", { fg = c.states.success })
  set("SnacksPickerUndoRemoved", { fg = c.states.danger })
  set("SnacksPickerUndoSaved", { fg = c.accent.primary })
  set("SnacksPickerUndoCurrent", { fg = c.states.warn })
  set("SnacksDashboardHeader", { fg = c.accent.primary })
  set("SnacksDashboardKey", { fg = s.keyword })
  set("SnacksDashboardDesc", { fg = c.fg.base })
  set("SnacksDashboardIcon", { fg = s.decorator })
  set("SnacksDashboardNormal", { fg = c.fg.base, bg = bg_editor })
  set("SnacksDashboardTerminal", { fg = c.fg.fg2, bg = bg_editor })
  set("SnacksNotifier", { fg = c.fg.base, bg = bg_elevated })
  set("SnacksNotifierMinimal", { fg = c.fg.base, bg = bg_elevated })
  set("SnacksNotifierHistory", { fg = c.fg.base, bg = bg_elevated })
  set("SnacksNotifierHistoryTitle", { fg = c.accent.primary, bold = opts.bold })
  set("SnacksScratch", { fg = c.fg.base, bg = bg_elevated })
  set("SnacksScratchTitle", { fg = c.accent.primary, bold = opts.bold })
  set("SnacksProfiler", { fg = c.fg.base, bg = bg_elevated })
  set("SnacksProfilerIcon", { fg = c.accent.primary })
  set("SnacksProfilerBadge", { fg = p.bg, bg = c.accent.primary })
  set("SnacksProfilerBadgeInfo", { fg = p.bg, bg = c.states.info })
  set("SnacksProfilerBadgeTrace", { fg = p.bg, bg = c.states.warn })
  set("SnacksProfilerHot", { fg = c.states.danger })
  set("SnacksProfilerLoaded", { fg = c.states.success })
  set("SnacksProfilerStarted", { fg = c.states.success })
  set("SnacksProfilerStopped", { fg = c.states.danger })
  set("SnacksZen", { fg = c.fg.base, bg = bg_editor })
  set("SnacksZenIcon", { fg = c.accent.primary })
  set("SnacksStatusColumn", { fg = c.fg.fg3, bg = bg_editor })
  set("SnacksStatusColumnMark", { fg = c.states.warn, bg = bg_editor })
  set("SnacksDiffAdd", { fg = c.states.success, bg = diff_add })
  set("SnacksDiffDelete", { fg = c.states.danger, bg = diff_delete })
  set("SnacksDiffChange", { fg = c.states.warn, bg = diff_change })
  set("SnacksDiffConflict", { fg = c.states.merge })
  set("SnacksDiffContext", { fg = c.fg.fg3 })
  set("SnacksDiffHeader", { fg = c.fg.base, bold = opts.bold })
  set("SnacksDiffLabel", { fg = p.bg, bg = c.accent.primary })
  set("SnacksGhNormal", { fg = c.fg.base, bg = bg_elevated })
  set("SnacksGhNormalFloat", { fg = c.fg.base, bg = bg_elevated })
  set("SnacksGhBorder", { fg = c.border.elevated, bg = bg_elevated })
  set("SnacksGhTitle", { fg = c.accent.primary, bold = opts.bold })
  set("SnacksGhFooter", { fg = c.fg.fg3 })
  set("SnacksGhBranch", { fg = c.accent.primary })
  set("SnacksGhAdditions", { fg = c.states.success })
  set("SnacksGhDeletions", { fg = c.states.danger })
  set("SnacksGhPrClean", { fg = c.states.success })
  set("SnacksGhPrDirty", { fg = c.states.warn })
  set("SnacksGhGray", { fg = c.fg.fg3 })
  set("SnacksGhGreen", { fg = c.states.success })
  set("SnacksGhRed", { fg = c.states.danger })
  set("SnacksGhPurple", { fg = c.accent.primary })
  set("SnacksGhUserBadge", { fg = p.bg, bg = c.accent.primary })
  set("SnacksGhBotBadge", { fg = p.bg, bg = c.states.warn })
  set("SnacksGhOwnerBadge", { fg = p.bg, bg = c.states.success })
  set("SnacksGhReactionBadge", { fg = c.fg.base, bg = bg_inset })
  set("SnacksGhSuggestionBadge", { fg = p.bg, bg = s.type })
  set("SnacksGhScratchBorder", { fg = c.border.elevated, bg = bg_elevated })
  set("SnacksGhScratchTitle", { fg = c.accent.primary, bg = bg_elevated, bold = opts.bold })

  -- Noice
  set("NoiceCmdlinePopup", { fg = c.fg.base, bg = bg_elevated })
  set("NoiceCmdlinePopupBorder", { fg = c.border.elevated, bg = bg_elevated })
  set("NoiceCmdlinePopupBorderSearch", { fg = c.states.warn, bg = bg_elevated })
  set("NoiceCmdlinePopupBorderInput", { fg = c.accent.primary, bg = bg_elevated })
  set("NoiceCmdlinePopupBorderCmdline", { fg = c.accent.primary, bg = bg_elevated })
  set("NoiceCmdlinePopupBorderLua", { fg = s.decorator, bg = bg_elevated })
  set("NoiceCmdlinePopupBorderHelp", { fg = c.states.success, bg = bg_elevated })
  set("NoiceCmdlinePopupBorderFilter", { fg = s.keyword, bg = bg_elevated })
  set("NoiceCmdlinePopupBorderCalculator", { fg = s.operator, bg = bg_elevated })
  set("NoiceCmdlinePopupBorderIncRename", { fg = c.states.warn, bg = bg_elevated })
  set("NoiceCmdlinePopupTitle", { fg = c.fg.base, bg = bg_elevated })
  set("NoiceCmdlineIcon", { fg = c.accent.primary, bg = bg_elevated })
  set("NoiceCmdlineIconSearch", { fg = c.states.warn, bg = bg_elevated })
  set("NoiceCmdlineIconCmdline", { fg = c.accent.primary, bg = bg_elevated })
  set("NoiceCmdlineIconLua", { fg = s.decorator, bg = bg_elevated })
  set("NoiceCmdlineIconHelp", { fg = c.states.success, bg = bg_elevated })
  set("NoiceCmdlineIconFilter", { fg = s.keyword, bg = bg_elevated })
  set("NoiceCmdlineIconCalculator", { fg = s.operator, bg = bg_elevated })
  set("NoiceCmdlineIconIncRename", { fg = c.states.warn, bg = bg_elevated })
  set("NoiceCmdlinePrompt", { fg = c.accent.primary })
  set("NoiceConfirmBorder", { fg = c.border.elevated, bg = bg_elevated })
  set("NoicePopup", { fg = c.fg.base, bg = bg_elevated })
  set("NoicePopupBorder", { fg = c.border.elevated, bg = bg_elevated })
  set("NoicePopupmenu", { fg = c.fg.base, bg = bg_elevated })
  set("NoicePopupmenuBorder", { fg = c.border.elevated, bg = bg_elevated })
  set("NoicePopupmenuSelected", { fg = c.fg.base, bg = visual })
  set("NoicePopupmenuMatch", { fg = c.states.info, bold = opts.bold })
  set("NoicePopupmenuItemKind", { fg = s.type })
  set("NoiceSplit", { fg = c.fg.base, bg = bg_editor })
  set("NoiceSplitBorder", { fg = c.border.window, bg = bg_editor })
  set("NoiceVirtualText", { fg = c.fg.fg3 })
  set("NoiceMini", { fg = c.fg.fg2, bg = bg_elevated })
  set("NoiceFormatProgressDone", { fg = c.accent.primary, bg = c.accent.primary })
  set("NoiceFormatProgressTodo", { fg = c.border.indent_guide, bg = c.border.indent_guide })
  set("NoiceFormatLevelDebug", { fg = c.fg.fg3 })
  set("NoiceFormatLevelTrace", { fg = c.fg.fg4 })
  set("NoiceFormatLevelInfo", { fg = c.states.info })
  set("NoiceFormatLevelWarn", { fg = c.states.warn })
  set("NoiceFormatLevelError", { fg = c.states.danger })
  set("NoiceLspProgressTitle", { fg = c.fg.base })
  set("NoiceLspProgressClient", { fg = c.fg.fg3 })
  set("NoiceLspProgressSpinner", { fg = c.states.warn })
  set("NoiceScrollbar", { fg = c.border.elevated })
  set("NoiceScrollbarThumb", { fg = c.fg.fg4 })
  link("NoiceCompletionItemKindDefault", "CmpItemKind")
  link("NoiceCompletionItemKindClass", "CmpItemKindClass")
  link("NoiceCompletionItemKindColor", "CmpItemKindConstant")
  link("NoiceCompletionItemKindConstant", "CmpItemKindConstant")
  link("NoiceCompletionItemKindConstructor", "CmpItemKindConstructor")
  link("NoiceCompletionItemKindEnum", "CmpItemKindEnum")
  link("NoiceCompletionItemKindEnumMember", "CmpItemKindEnumMember")
  link("NoiceCompletionItemKindField", "CmpItemKindField")
  link("NoiceCompletionItemKindFile", "Directory")
  link("NoiceCompletionItemKindFolder", "Directory")
  link("NoiceCompletionItemKindFunction", "CmpItemKindFunction")
  link("NoiceCompletionItemKindInterface", "CmpItemKindInterface")
  link("NoiceCompletionItemKindKeyword", "CmpItemKindKeyword")
  link("NoiceCompletionItemKindMethod", "CmpItemKindMethod")
  link("NoiceCompletionItemKindModule", "CmpItemKindModule")
  link("NoiceCompletionItemKindProperty", "CmpItemKindProperty")
  link("NoiceCompletionItemKindSnippet", "CmpItemKindSnippet")
  link("NoiceCompletionItemKindStruct", "CmpItemKindClass")
  link("NoiceCompletionItemKindText", "Normal")
  link("NoiceCompletionItemKindUnit", "CmpItemKindNumber")
  link("NoiceCompletionItemKindValue", "CmpItemKindConstant")
  link("NoiceCompletionItemKindVariable", "CmpItemKindVariable")

  -- File tree plugins
  set("NeoTreeNormal", { fg = c.fg.base, bg = bg_editor })
  set("NeoTreeNormalNC", { fg = c.fg.base, bg = bg_editor })
  set("NeoTreeSignColumn", { bg = bg_editor })
  set("NeoTreeEndOfBuffer", { fg = bg_editor, bg = bg_editor })
  set("NeoTreeWinSeparator", { fg = c.border.window, bg = bg_editor })
  set("NeoTreeCursorLine", { bg = hover })
  set("NeoTreeRootName", { fg = c.fg.base, bold = opts.bold })
  set("NeoTreeDirectoryIcon", { fg = c.accent.primary })
  set("NeoTreeDirectoryName", { fg = c.accent.primary })
  set("NeoTreeFileName", { fg = c.fg.fg2 })
  set("NeoTreeFileNameOpened", { fg = c.fg.base, bold = opts.bold })
  set("NeoTreeIndentMarker", { fg = c.border.indent_guide })
  set("NeoTreeExpander", { fg = c.fg.fg4 })
  set("NeoTreeDimText", { fg = c.fg.fg4 })
  set("NeoTreeModified", { fg = c.states.warn })
  set("NeoTreeGitAdded", { fg = c.states.success })
  set("NeoTreeGitDeleted", { fg = c.states.danger })
  set("NeoTreeGitModified", { fg = c.states.warn })
  set("NeoTreeGitRenamed", { fg = c.states.warn })
  set("NeoTreeGitStaged", { fg = c.states.success })
  set("NeoTreeGitUnstaged", { fg = c.states.warn })
  set("NeoTreeGitUntracked", { fg = c.states.success })
  set("NeoTreeGitIgnored", { fg = c.fg.fg4 })
  set("NeoTreeGitConflict", { fg = c.states.merge })
  set("NeoTreeBufferNumber", { fg = c.fg.fg4 })
  set("NeoTreeDotfile", { fg = c.fg.fg4 })
  set("NeoTreeFileIcon", { fg = c.fg.fg2 })
  set("NeoTreeFileStats", { fg = c.fg.fg4 })
  set("NeoTreeFileStatsHeader", { fg = c.fg.fg3, bold = opts.bold })
  set("NeoTreeFilterTerm", { fg = c.states.warn })
  set("NeoTreeFloatNormal", { fg = c.fg.base, bg = bg_elevated })
  set("NeoTreeFloatBorder", { fg = c.border.elevated, bg = bg_elevated })
  set("NeoTreeFloatTitle", { fg = c.accent.primary, bg = bg_elevated, bold = opts.bold })
  set("NeoTreeHiddenByName", { fg = c.fg.fg4 })
  set("NeoTreeIgnored", { fg = c.fg.fg4 })
  set("NeoTreeMessage", { fg = c.fg.fg3 })
  set("NeoTreePreview", { fg = p.bg, bg = c.accent.primary })
  set("NeoTreeSelected", { fg = c.fg.base, bg = hover })
  set("NeoTreeStats", { fg = c.fg.fg4 })
  set("NeoTreeStatsHeader", { fg = c.fg.fg3, bold = opts.bold })
  set("NeoTreeSymbolicLinkTarget", { fg = c.accent.link })
  set("NeoTreeTabActive", { fg = c.fg.base, bg = bg_window, bold = opts.bold })
  set("NeoTreeTabInactive", { fg = c.fg.fg3, bg = bg_window })
  set("NeoTreeTabSeparatorActive", { fg = c.border.window, bg = bg_editor })
  set("NeoTreeTabSeparatorInactive", { fg = c.border.window, bg = bg_editor })
  set("NeoTreeTitleBar", { fg = c.accent.primary, bg = bg_editor, bold = opts.bold })
  set("NeoTreeVertSplit", { fg = c.border.window, bg = bg_editor })
  set("NeoTreeStatusLine", { fg = c.fg.fg2, bg = bg_editor })
  set("NeoTreeStatusLineNC", { fg = c.fg.fg3, bg = bg_editor })
  set("NeoTreeWindowsHidden", { fg = c.fg.fg4 })
  set("NvimTreeNormal", { fg = c.fg.base, bg = bg_editor })
  set("NvimTreeNormalNC", { fg = c.fg.base, bg = bg_editor })
  set("NvimTreeCursorLine", { bg = visual })
  set("NvimTreeFolderName", { fg = c.accent.primary })
  set("NvimTreeFolderIcon", { fg = c.accent.primary })
  set("NvimTreeOpenedFolderName", { fg = c.accent.primary, bold = opts.bold })
  set("NvimTreeRootFolder", { fg = c.fg.base, bold = opts.bold })
  set("NvimTreeSpecialFile", { fg = c.states.warn })
  set("NvimTreeImageFile", { fg = s.type })
  set("NvimTreeSymlink", { fg = c.accent.link })
  set("NvimTreeGitDirty", { fg = c.states.warn })
  set("NvimTreeGitNew", { fg = c.states.success })
  set("NvimTreeGitDeleted", { fg = c.states.danger })
  set("NvimTreeGitStaged", { fg = c.states.success })
  set("NvimTreeGitMerge", { fg = c.states.merge })
  set("NvimTreeGitRenamed", { fg = c.states.warn })
  set("NvimTreeGitIgnored", { fg = c.fg.fg4 })

  -- Git, Trouble, and bufferline
  set("GitSignsAdd", { fg = c.states.success, bg = bg_editor })
  set("GitSignsChange", { fg = c.states.warn, bg = bg_editor })
  set("GitSignsDelete", { fg = c.states.danger, bg = bg_editor })
  set("GitSignsTopdelete", { fg = c.states.danger, bg = bg_editor })
  set("GitSignsChangedelete", { fg = c.states.warn, bg = bg_editor })
  set("GitSignsUntracked", { fg = c.states.success, bg = bg_editor })
  set("GitSignsAddNr", { fg = c.states.success, bg = bg_editor })
  set("GitSignsChangeNr", { fg = c.states.warn, bg = bg_editor })
  set("GitSignsDeleteNr", { fg = c.states.danger, bg = bg_editor })
  set("GitSignsTopdeleteNr", { fg = c.states.danger, bg = bg_editor })
  set("GitSignsChangedeleteNr", { fg = c.states.warn, bg = bg_editor })
  set("GitSignsUntrackedNr", { fg = c.states.success, bg = bg_editor })
  set("GitSignsAddCul", { fg = c.states.success, bg = cursorline })
  set("GitSignsChangeCul", { fg = c.states.warn, bg = cursorline })
  set("GitSignsDeleteCul", { fg = c.states.danger, bg = cursorline })
  set("GitSignsAddLn", { bg = diff_add })
  set("GitSignsChangeLn", { bg = diff_change })
  set("GitSignsDeleteLn", { bg = diff_delete })
  set("GitSignsTopdeleteLn", { bg = diff_delete })
  set("GitSignsChangedeleteLn", { bg = diff_change })
  set("GitSignsUntrackedLn", { bg = diff_add })
  set("GitSignsAddInline", { bg = diff_add })
  set("GitSignsChangeInline", { bg = diff_text })
  set("GitSignsDeleteInline", { bg = diff_delete })
  set("GitSignsAddLnInline", { bg = diff_add })
  set("GitSignsChangeLnInline", { bg = diff_text })
  set("GitSignsDeleteLnInline", { bg = diff_delete })
  set("GitSignsCurrentLineBlame", { fg = c.fg.fg4, italic = opts.italic })
  set("GitSignsAddPreview", { fg = c.states.success })
  set("GitSignsDeletePreview", { fg = c.states.danger })
  set("GitSignsStagedAdd", { fg = blend(c.states.success, c.fg.fg3, 0.60), bg = bg_editor })
  set("GitSignsStagedChange", { fg = blend(c.states.warn, c.fg.fg3, 0.60), bg = bg_editor })
  set("GitSignsStagedDelete", { fg = blend(c.states.danger, c.fg.fg3, 0.60), bg = bg_editor })
  set("GitSignsStagedTopdelete", { fg = blend(c.states.danger, c.fg.fg3, 0.60), bg = bg_editor })
  set("GitSignsStagedChangedelete", { fg = blend(c.states.warn, c.fg.fg3, 0.60), bg = bg_editor })
  set("GitSignsStagedUntracked", { fg = blend(c.states.success, c.fg.fg3, 0.60), bg = bg_editor })
  link("GitGutterAdd", "DiffAdd")
  link("GitGutterChange", "DiffChange")
  link("GitGutterDelete", "DiffDelete")
  set("TroubleNormal", { fg = c.fg.base, bg = bg_editor })
  set("TroubleNormalNC", { fg = c.fg.base, bg = bg_editor })
  set("TroubleCount", { fg = c.accent.primary, bg = visual })
  set("TroubleText", { fg = c.fg.fg2 })
  set("TroubleIndent", { fg = c.border.indent_guide })
  set("TroubleIndentFoldClosed", { fg = c.fg.fg4 })
  set("TroubleIndentFoldOpen", { fg = c.fg.fg4 })
  set("TroubleIndentLast", { fg = c.border.indent_guide })
  set("TroubleIndentMiddle", { fg = c.border.indent_guide })
  set("TroubleIndentTop", { fg = c.border.indent_guide })
  set("TroubleIndentWs", { fg = c.border.indent_guide })
  set("TroubleBasename", { fg = c.fg.base, bold = opts.bold })
  set("TroubleDirectory", { fg = c.fg.fg3 })
  set("TroubleFilename", { fg = c.fg.base })
  set("TroubleSource", { fg = c.fg.fg4 })
  set("TroubleCode", { fg = s.constant })
  set("TroublePos", { fg = c.fg.fg4 })
  set("TroublePreview", { bg = visual })
  set("TroubleStatusline", { fg = c.fg.fg2, bg = bg_window })
  set("TroubleIconDirectory", { fg = c.accent.primary })
  set("TroubleIconFile", { fg = c.fg.fg2 })
  for _, item in ipairs({
    { "Array", s.type },
    { "Boolean", s.number },
    { "Class", s.type },
    { "Constant", s.constant },
    { "Constructor", s.type },
    { "Enum", s.enum },
    { "EnumMember", s.enum_member },
    { "Event", s.decorator },
    { "Field", s.property },
    { "Function", s.func },
    { "Interface", s.interface },
    { "Key", s.constant },
    { "Method", s.method },
    { "Module", s.namespace },
    { "Namespace", s.namespace },
    { "Null", c.fg.fg4 },
    { "Number", s.number },
    { "Object", s.type },
    { "Operator", s.operator },
    { "Package", s.namespace },
    { "Property", s.property },
    { "String", s.string },
    { "Struct", s.type },
    { "TypeParameter", s.interface },
    { "Variable", s.variable },
  }) do
    set("TroubleIcon" .. item[1], { fg = item[2] })
  end
  local bufferline = M.bufferline_highlights(opts.variant)
  for group, spec in pairs(bufferline) do
    local name = "BufferLine"
      .. group
        :gsub("_(%l)", function(letter)
          return letter:upper()
        end)
        :gsub("^%l", string.upper)
    set(name, spec)
  end
  set("BufferLineFill", { bg = bg_window })
  set("BufferLineOffsetSeparator", { fg = c.border.window, bg = bg_window })
  set("BufferLineGroupLabel", { fg = c.fg.base, bg = bg_inset })
  set("BufferLineGroupSeparator", { fg = c.border.window, bg = bg_window })

  -- Misc plugin groups
  set("MiniFilesNormal", { fg = c.fg.base, bg = bg_elevated })
  set("MiniFilesBorder", { fg = c.border.elevated, bg = bg_elevated })
  set("MiniFilesTitle", { fg = c.fg.fg2, bg = bg_elevated })
  set("MiniFilesTitleFocused", { fg = c.accent.primary, bg = bg_elevated, bold = opts.bold })
  set("MiniFilesCursorLine", { bg = visual })
  set("MiniFilesDirectory", { fg = c.accent.primary })
  set("MiniFilesFile", { fg = c.fg.base })
  set("MiniFilesBorderModified", { fg = c.states.warn, bg = bg_elevated })
  set("MiniFilesActionCopy", { fg = c.states.success })
  set("MiniFilesActionCreate", { fg = c.states.success })
  set("MiniFilesActionDelete", { fg = c.states.danger })
  set("MiniFilesActionMove", { fg = c.states.warn })
  set("MiniFilesActionRename", { fg = c.states.warn })
  set("MiniSurroundHighlight", { bg = visual })
  set("YaziFloat", { fg = c.fg.base, bg = bg_elevated })
  set("YaziFloatBorder", { fg = c.border.elevated, bg = bg_elevated })
  set("YaziBufferHovered", { bg = visual })
  set("YaziBufferHoveredInSameDirectory", { bg = hover })
  set("FlashMatch", { fg = p.bg, bg = search })
  set("FlashCurrent", { fg = p.bg, bg = c.states.warn, bold = opts.bold })
  set("FlashLabel", { fg = p.bg, bg = s.keyword, bold = opts.bold })
  set("FlashBackdrop", { fg = c.fg.fg4 })
  set("FlashPrompt", { fg = c.fg.base, bg = bg_elevated })
  set("FlashPromptIcon", { fg = c.states.warn, bg = bg_elevated })
  set("FlashCursor", { reverse = true })
  set("LspReferenceRead", { bg = hover })
  set("LspReferenceText", { bg = hover })
  set("LspReferenceWrite", { bg = hover })

  -- render-markdown.nvim
  set("RenderMarkdownH1", { fg = c.accent.primary, bold = opts.bold })
  set("RenderMarkdownH2", { fg = s.type, bold = opts.bold })
  set("RenderMarkdownH3", { fg = s.keyword, bold = opts.bold })
  set("RenderMarkdownH4", { fg = s.parameter, bold = opts.bold })
  set("RenderMarkdownH5", { fg = s.constant, bold = opts.bold })
  set("RenderMarkdownH6", { fg = s.string, bold = opts.bold })
  set("RenderMarkdownH1Bg", { bg = blend(c.accent.primary, c.bg.editor, 0.16) })
  set("RenderMarkdownH2Bg", { bg = blend(s.type, c.bg.editor, 0.16) })
  set("RenderMarkdownH3Bg", { bg = blend(s.keyword, c.bg.editor, 0.16) })
  set("RenderMarkdownH4Bg", { bg = blend(s.parameter, c.bg.editor, 0.16) })
  set("RenderMarkdownH5Bg", { bg = blend(s.constant, c.bg.editor, 0.16) })
  set("RenderMarkdownH6Bg", { bg = blend(s.string, c.bg.editor, 0.16) })
  set("RenderMarkdownCode", { bg = bg_window })
  set("RenderMarkdownCodeBorder", { fg = c.border.editor, bg = bg_window })
  set("RenderMarkdownCodeFallback", { fg = c.fg.fg3, bg = bg_window })
  set("RenderMarkdownCodeInfo", { fg = c.fg.fg3, bg = bg_window })
  set("RenderMarkdownCodeInline", { fg = s.string, bg = bg_inset })
  set("RenderMarkdownBullet", { fg = s.keyword })
  set("RenderMarkdownDash", { fg = c.border.editor })
  set("RenderMarkdownTableHead", { fg = c.accent.primary, bold = opts.bold })
  set("RenderMarkdownTableRow", { fg = c.border.editor })
  set("RenderMarkdownMath", { fg = s.operator })
  set("RenderMarkdownIndent", { fg = c.border.indent_guide })
  set("RenderMarkdownQuote", { fg = c.fg.fg3 })
  set("RenderMarkdownQuote1", { fg = c.accent.primary })
  set("RenderMarkdownQuote2", { fg = s.type })
  set("RenderMarkdownQuote3", { fg = s.keyword })
  set("RenderMarkdownQuote4", { fg = s.parameter })
  set("RenderMarkdownQuote5", { fg = s.constant })
  set("RenderMarkdownQuote6", { fg = s.string })
  set("RenderMarkdownChecked", { fg = c.states.success })
  set("RenderMarkdownUnchecked", { fg = c.fg.fg4 })
  set("RenderMarkdownTodo", { fg = c.states.warn })
  set("RenderMarkdownInfo", { fg = c.states.info })
  set("RenderMarkdownSuccess", { fg = c.states.success })
  set("RenderMarkdownWarn", { fg = c.states.warn })
  set("RenderMarkdownError", { fg = c.states.danger })
  set("RenderMarkdownHint", { fg = c.states.info })
  set("RenderMarkdownLink", { fg = c.accent.link, underline = opts.underline })
  set("RenderMarkdownWikiLink", { fg = c.accent.link, underline = opts.underline })
  set("RenderMarkdownLinkTitle", { fg = s.func })
  set("RenderMarkdownHtmlComment", { fg = s.comment, italic = opts.italic_comments })
  set("RenderMarkdownSign", { fg = c.accent.primary })

  -- todo-comments.nvim
  local todo_colors = {
    TODO = c.accent.primary,
    FIX = c.states.danger,
    FIXME = c.states.danger,
    BUG = c.states.danger,
    FIXIT = c.states.danger,
    ISSUE = c.states.danger,
    HACK = c.states.warn,
    WARN = c.states.warn,
    WARNING = c.states.warn,
    XXX = c.states.warn,
    PERF = s.type,
    OPTIM = s.type,
    PERFORMANCE = s.type,
    OPTIMIZE = s.type,
    NOTE = c.states.info,
    INFO = c.states.info,
    TEST = c.states.success,
    TESTING = c.states.success,
    PASSED = c.states.success,
    FAILED = c.states.danger,
  }
  for name, color in pairs(todo_colors) do
    set("TodoFg" .. name, { fg = color, bold = opts.bold })
    set("TodoBg" .. name, { fg = p.bg, bg = color, bold = opts.bold })
    set("TodoSign" .. name, { fg = color, bg = bg_editor })
  end

  -- nvim-dap and nvim-dap-ui
  set("DapUINormal", { fg = c.fg.base, bg = bg_window })
  set("DapUIFloatNormal", { fg = c.fg.base, bg = bg_elevated })
  set("DapUIFloatBorder", { fg = c.border.elevated, bg = bg_elevated })
  set("DapUIVariable", { fg = s.variable })
  set("DapUIScope", { fg = c.accent.primary, bold = opts.bold })
  set("DapUIType", { fg = s.type })
  set("DapUIValue", { fg = c.fg.base })
  set("DapUIModifiedValue", { fg = c.states.warn, bold = opts.bold })
  set("DapUIDecoration", { fg = c.accent.primary })
  set("DapUIThread", { fg = c.states.success })
  set("DapUIStoppedThread", { fg = c.states.warn })
  set("DapUIFrameName", { fg = c.fg.base })
  set("DapUICurrentFrameName", { fg = c.states.warn, bold = opts.bold })
  set("DapUISource", { fg = s.namespace })
  set("DapUILineNumber", { fg = c.fg.fg3 })
  set("DapUIWatchesEmpty", { fg = c.fg.fg4 })
  set("DapUIWatchesValue", { fg = c.states.success })
  set("DapUIWatchesError", { fg = c.states.danger })
  set("DapUIBreakpointsPath", { fg = c.accent.primary })
  set("DapUIBreakpointsInfo", { fg = c.states.info })
  set("DapUIBreakpointsCurrentLine", { fg = c.states.warn, bold = opts.bold })
  set("DapUIBreakpointsLine", { fg = c.fg.fg3 })
  set("DapUIBreakpointsDisabledLine", { fg = c.fg.fg4 })
  set("DapUIWinSelect", { fg = c.accent.primary, bold = opts.bold })
  set("DapUIEndOfBuffer", { fg = bg_window, bg = bg_window })
  link("DapUIEndofBuffer", "DapUIEndOfBuffer")
  set("DapUIPlayPause", { fg = c.states.success })
  set("DapUIRestart", { fg = c.states.success })
  set("DapUIStop", { fg = c.states.danger })
  set("DapUIUnavailable", { fg = c.fg.fg4 })
  set("DapUIStepOver", { fg = c.accent.primary })
  set("DapUIStepInto", { fg = c.accent.primary })
  set("DapUIStepBack", { fg = c.accent.primary })
  set("DapUIStepOut", { fg = c.accent.primary })
  link("DapUIPlayPauseNC", "DapUIPlayPause")
  link("DapUIRestartNC", "DapUIRestart")
  link("DapUIStopNC", "DapUIStop")
  link("DapUIUnavailableNC", "DapUIUnavailable")
  link("DapUIStepOverNC", "DapUIStepOver")
  link("DapUIStepIntoNC", "DapUIStepInto")
  link("DapUIStepBackNC", "DapUIStepBack")
  link("DapUIStepOutNC", "DapUIStepOut")
  set("NvimDapVirtualText", { fg = c.fg.fg3, italic = opts.italic })
  set("NvimDapVirtualTextChanged", { fg = c.states.warn, italic = opts.italic })
  set("NvimDapVirtualTextError", { fg = c.states.danger, italic = opts.italic })
  set("NvimDapVirtualTextInfo", { fg = c.states.info, italic = opts.italic })

  -- grug-far.nvim
  set("GrugFarHelpHeader", { fg = c.accent.primary, bold = opts.bold })
  set("GrugFarHelpHeaderKey", { fg = c.states.warn })
  set("GrugFarHelpWinHeader", { fg = c.accent.primary, bold = opts.bold })
  set("GrugFarHelpWinActionPrefix", { fg = s.keyword })
  set("GrugFarHelpWinActionText", { fg = c.fg.fg2 })
  set("GrugFarHelpWinActionKey", { fg = c.states.warn })
  set("GrugFarHelpWinActionDescription", { fg = c.fg.base, bg = bg_elevated })
  set("GrugFarInputLabel", { fg = c.accent.primary, bold = opts.bold })
  set("GrugFarInputPlaceholder", { fg = c.fg.fg4, italic = opts.italic })
  set("GrugFarResultsHeader", { fg = c.fg.fg3 })
  set("GrugFarResultsStats", { fg = c.fg.fg3 })
  set("GrugFarResultsActionMessage", { fg = c.states.info })
  set("GrugFarResultsMatch", { fg = c.fg.base, bg = diff_text })
  set("GrugFarResultsMatchAdded", { fg = c.states.success, bg = diff_add })
  set("GrugFarResultsMatchRemoved", { fg = c.states.danger, bg = diff_delete })
  set("GrugFarResultsPath", { fg = c.accent.link, underline = opts.underline })
  set("GrugFarResultsLineNr", { fg = c.fg.fg4 })
  set("GrugFarResultsCursorLineNo", { fg = c.accent.primary, bold = opts.bold })
  set("GrugFarResultsColumnNr", { fg = c.fg.fg4 })
  set("GrugFarResultsNumbersSeparator", { fg = c.fg.fg4 })
  set("GrugFarResultsChangeIndicator", { fg = c.states.warn })
  set("GrugFarResultsRemoveIndicator", { fg = c.states.danger })
  set("GrugFarResultsAddIndicator", { fg = c.states.success })
  set("GrugFarResultsDiffSeparatorIndicator", { fg = c.border.editor })
  set("GrugFarResultsCmdHeader", { fg = c.accent.link, underline = opts.underline })
  set("GrugFarResultsNumberLabel", { fg = s.constant })
  set("GrugFarResultsLongLineStr", { fg = c.fg.fg4 })
  set("GrugFarVisualBufrange", { bg = visual })

  -- crates.nvim and venv-selector.nvim
  set("None", {})
  set("CratesNvimSearching", { fg = c.states.info })
  set("CratesNvimLoading", { fg = c.states.info })
  set("CratesNvimVersion", { fg = c.states.info })
  set("CratesNvimPreRelease", { fg = c.states.warn })
  set("CratesNvimYanked", { fg = c.states.danger })
  set("CratesNvimNoMatch", { fg = c.states.danger })
  set("CratesNvimUpgrade", { fg = c.states.warn })
  set("CratesNvimError", { fg = c.states.danger })
  set("CratesNvimPopupTitle", { fg = c.accent.primary, bold = opts.bold })
  set("CratesNvimPopupPillText", { fg = c.fg.base, bg = bg_inset })
  set("CratesNvimPopupPillBorder", { fg = c.border.inset })
  set("CratesNvimPopupDescription", { fg = c.fg.fg3 })
  set("CratesNvimPopupLabel", { fg = s.namespace })
  set("CratesNvimPopupValue", { fg = s.string })
  set("CratesNvimPopupUrl", { fg = c.accent.link, underline = opts.underline })
  set("CratesNvimPopupVersion", { fg = c.fg.base })
  set("CratesNvimPopupPreRelease", { fg = c.states.warn })
  set("CratesNvimPopupYanked", { fg = c.states.danger })
  set("CratesNvimPopupVersionDate", { fg = c.fg.fg4 })
  set("CratesNvimPopupFeature", { fg = s.type })
  set("CratesNvimPopupEnabled", { fg = c.states.success })
  set("CratesNvimPopupTransitive", { fg = c.states.info })
  set("CratesNvimPopupNormalDependenciesTitle", { fg = s.keyword, bold = opts.bold })
  set("CratesNvimPopupBuildDependenciesTitle", { fg = s.keyword, bold = opts.bold })
  set("CratesNvimPopupDevDependenciesTitle", { fg = s.keyword, bold = opts.bold })
  set("CratesNvimPopupDependency", { fg = c.fg.base })
  set("CratesNvimPopupOptional", { fg = c.fg.fg4 })
  set("CratesNvimPopupDependencyVersion", { fg = s.string })
  set("CratesNvimPopupLoading", { fg = c.states.info })
  set("CmpItemKindVersion", { fg = c.states.info })
  set("CmpItemKindFeature", { fg = s.type })
  set("BlinkCmpKindVersion", { fg = c.states.info })
  set("BlinkCmpKindFeature", { fg = s.type })
  set("VenvSelectActiveVenv", { fg = c.states.success })
  set("VenvSelectMarker", { fg = c.states.success })
  set("VenvLogDebug", { fg = c.fg.fg3 })
  set("VenvLogInfo", { fg = c.states.info })
  set("VenvLogWarning", { fg = c.states.warn })
  set("VenvLogError", { fg = c.states.danger })
  set("VenvLogTrace", { fg = c.fg.fg4 })
  set("VenvLogTimestamp", { fg = c.fg.fg4 })

  -- Copilot, SmoothCursor, litee.nvim, gh.nvim
  set("CopilotSuggestion", { fg = c.fg.fg4, italic = opts.italic })
  set("CopilotAnnotation", { fg = c.fg.fg3 })
  set("SmoothCursor", { fg = c.states.warn })
  set("SmoothCursorRed", { fg = c.states.danger })
  set("SmoothCursorOrange", { fg = s.parameter })
  set("SmoothCursorYellow", { fg = c.states.warn })
  set("SmoothCursorGreen", { fg = c.states.success })
  set("SmoothCursorAqua", { fg = s.type })
  set("SmoothCursorBlue", { fg = c.accent.primary })
  set("SmoothCursorPurple", { fg = c.accent.primary })
  set("LTBoolean", { fg = s.number })
  set("LTConstant", { fg = s.constant })
  set("LTConstructor", { fg = s.type })
  set("LTField", { fg = s.property })
  set("LTFunction", { fg = s.func })
  set("LTMethod", { fg = s.method })
  set("LTNamespace", { fg = s.namespace })
  set("LTNumber", { fg = s.number })
  set("LTOperator", { fg = s.operator })
  set("LTParameter", { fg = s.parameter })
  set("LTParameterReference", { fg = s.parameter })
  set("LTString", { fg = s.string })
  set("LTSymbol", { fg = c.accent.primary })
  set("LTSymbolDetail", { fg = c.fg.fg3, italic = opts.italic })
  set("LTSymbolJump", { fg = p.bg, bg = c.accent.primary, bold = opts.bold })
  set("LTSymbolJumpRefs", { fg = p.bg, bg = c.states.warn, bold = opts.bold })
  set("LTType", { fg = s.type })
  set("LTURI", { fg = c.accent.link, underline = opts.underline })
  set("LTIndentGuide", { fg = c.border.indent_guide })
  set("LTExpandedGuide", { fg = c.border.indent_guide_active })
  set("LTCollapsedGuide", { fg = c.border.indent_guide })
  set("LTSelectFiletree", { fg = c.fg.base, bg = visual })
  set("LTNormalSB", { fg = c.fg.base, bg = bg_window })
  link("NormalSB", "LTNormalSB")
  set("GHThreadSep", { fg = c.border.elevated, bg = bg_elevated })
  set("GHThreadSepAlt", { fg = c.border.editor, bg = bg_window })

  set_language_links()

  vim.g.fzf_colors = vim.g.fzf_colors
    or {
      fg = { "fg", "Normal" },
      bg = { "bg", "Normal" },
      hl = { "fg", "Search" },
      ["fg+"] = { "fg", "Normal" },
      ["bg+"] = { "bg", "Normal" },
      ["hl+"] = { "fg", "CatppuccinOrange" },
      info = { "fg", "CatppuccinPurple" },
      border = { "fg", "Ignore" },
      prompt = { "fg", "CatppuccinGreen" },
      pointer = { "fg", "Exception" },
      marker = { "fg", "Keyword" },
      spinner = { "fg", "Label" },
      header = { "fg", "Comment" },
    }

  return c
end

return M

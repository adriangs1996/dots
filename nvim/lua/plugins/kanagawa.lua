return {
  "rebelot/kanagawa.nvim",
  lazy = false,
  priority = 1001,
  opts = {},

  config = function()
    require("kanagawa").setup({
      keywordStyle = { italic = true },

      colors = {
        theme = {
          all = {
            ui = {
              bg_gutter = "none",
            },
          },
        },
        palette = {
          dragonViolet = "#8A93b0",
          dragonAqua = "#8fa49e",
          -- dragonBlack3 = "#0d0c0c",
        },
      },

      overrides = function(colors)
        local theme = colors.theme
        local popup_bg = theme.ui.bg

        local makeDiagnosticColor = function(color)
          local c = require("kanagawa.lib.color")
          return { fg = color, bg = c(color):blend(theme.ui.bg, 0.95):to_hex() }
        end

        return {
          Pmenu = { fg = theme.ui.shade0, bg = theme.ui.bg_p1 }, -- add `blend = vim.o.pumblend` to enable transparency
          PmenuSel = { fg = "NONE", bg = theme.ui.bg_p2 },
          PmenuSbar = { bg = theme.ui.bg_m1 },
          PmenuThumb = { bg = theme.ui.bg_p2 },
          NormalFloat = { bg = popup_bg, blend = 0 },
          FloatBorder = { bg = popup_bg },
          NoiceCmdlinePopup = { bg = popup_bg },
          NoiceCmdlinePopupTitle = { bg = popup_bg },
          NoiceCmdlinePopupBorder = { bg = popup_bg },
          NoiceCmdlineIcon = { bg = popup_bg },
          FloatTitle = { bg = "none" },
          NormalDark = { fg = theme.ui.fg_dim, bg = theme.ui.bg_m3 },
          LazyNormal = { bg = theme.ui.bg_m3, fg = theme.ui.fg_dim },
          MasonNormal = { bg = theme.ui.bg_m3, fg = theme.ui.fg_dim },

          DiagnosticVirtualTextHint = makeDiagnosticColor(theme.diag.hint),
          DiagnosticVirtualTextInfo = makeDiagnosticColor(theme.diag.info),
          DiagnosticVirtualTextWarn = makeDiagnosticColor(theme.diag.warning),
          DiagnosticVirtualTextError = makeDiagnosticColor(theme.diag.error),

          -- ["Keyword"] = { fg = colors.palette.dragonPink },
          -- ["@type.builtin"] = { fg = colors.palette.dragonPink },
          ["Type"] = { fg = colors.palette.dragonAqua },
          ["PreProc"] = { fg = colors.palette.dragonOrange },
          ["Special"] = { fg = colors.palette.dragonOrange },
          ["@lsp.type.namespace"] = { fg = colors.palette.dragonOrange },
          ["Number"] = { fg = colors.palette.dragonOrange },
          -- ["Function"] = { fg = "#7DA4B2" },
          ["@lsp.mod.readonly.typescript"] = {},
          ["@lsp.mod.readonly.typescriptreact"] = {},
          ["@lsp.typemod.function.readonly.typescript"] = {},
        }
      end,
    })
  end,
}

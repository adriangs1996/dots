return {
  "gbprod/nord.nvim",
  config = function()
    -- local tk = require("tokyonight.colors.storm")
    -- local cp = require("catppuccin.palettes.frappe")
    -- local rp = require("rose-pine.palette")

    require("nord").setup({

      -- Override the default colors
      ---@param colors Nord.Palette
      on_colors = function(colors)
        -- colors.polar_night.origin = "#1e2127"
        colors.polar_night.origin = "#191c22"

        -- colors.polar_night.origin = "#2e3440"
        -- colors.polar_night.origin = "#191c22"
        colors.polar_night.bright = "#242933"
        colors.polar_night.brighter = "#1e2127"
      end,

      transparent = false, -- Enable this to disable setting the background color

      ---@param c Nord.Palette
      on_highlights = function(h, c)
        h["@type.builtin"] = { fg = c.frost.polar_water }
        -- h["@string.special.symbol.ruby"] = { fg = "#7B88A1" }
        -- h["@string.special.symbol.ruby"] = { fg = c.aurora.yellow }
        -- h["@type"] = { fg = c.aurora.yellow }
        -- h["Type"] = { fg = c.aurora.yellow }
        h["@variable.parameter"] = { fg = c.snow_storm.origin, italic = false }
        -- h["@variable.parameter"] = { fg = "#7D7C9B", italic = true }

        h["Interface"] = { fg = c.aurora.orange }
        h["@constant"] = { fg = c.aurora.orange }
        h["@lsp.type.interface"] = { fg = c.aurora.orange }
        h["@lsp.type.namespace.ruby"] = { fg = c.aurora.orange }
        h["@variable.member.ruby"] = { fg = c.aurora.orange }

        h["@tag.builtin"] = { fg = c.frost.artic_ocean }

        h["@string.special.symbol.ruby"] = { fg = c.aurora.yellow }
        h["@variable.member"] = { fg = c.aurora.yellow }
        h["@property"] = { fg = c.aurora.yellow }

        h["Repeat"] = { fg = c.aurora.red, italic = false }
        h["Conditional"] = { fg = c.aurora.red, italic = false }
        h["Exception"] = { fg = c.aurora.red, italic = false }
        h["@keyword.return"] = { fg = c.aurora.red, italic = false }
        h["@keyword.repeat"] = { fg = c.aurora.red, italic = false }
        h["@keyword.conditional"] = { fg = c.aurora.red, italic = false }

        -- h["LineNr"] = { bg = "#1e2127", fg = "#7b88a1" }
        -- h["SignColumn"] = { bg = "#1e2127", fg = "#7b88a1" }
        -- h["FoldColumn"] = { bg = "#1e2127", fg = "#7b88a1" }

        -- h["Visual"] = { fg = c.none, bg = c.polar_night.brightest } -- Visual mode selection
        -- h["VisualNOS"] = { fg = c.none, bg = c.polar_night.brightest } -- Visual mode selection when vim is "Not Owning the Selection".
        -- h["CursorLine"] = { fg = c.snow_storm.brightest, bg = c.polar_night.brighter }

        h["NeoTreeNormal"] = { fg = c.snow_storm.origin, bg = c.polar_night.origin }
        h["NeoTreeNormalNC"] = { fg = c.snow_storm.origin, bg = c.polar_night.origin }
        h["NeoTreeSignColumn"] = { bg = c.polar_night.origin }
        h["NeoTreeEndOfBuffer"] = { fg = c.polar_night.origin, bg = c.polar_night.origin }
        h["NeoTreeWinSeparator"] = { fg = c.polar_night.bright, bg = c.polar_night.origin }
        h["NeoTreeCursorLine"] = { bg = c.polar_night.bright }

        h["NeoTreeRootName"] = { fg = c.frost.polar_water, bold = true }
        h["NeoTreeDirectoryIcon"] = { fg = c.frost.artic_water }
        h["NeoTreeDirectoryName"] = { fg = c.frost.artic_water }
        h["NeoTreeFileName"] = { fg = c.snow_storm.origin }
        h["NeoTreeFileNameOpened"] = { fg = c.snow_storm.origin, bold = true }

        h["NeoTreeIndentMarker"] = { fg = c.polar_night.light }
        h["NeoTreeExpander"] = { fg = c.polar_night.light }
        h["NeoTreeDimText"] = { fg = c.polar_night.brightest }
        h["NeoTreeStats"] = { fg = c.polar_night.light }
        h["NeoTreeStatsHeader"] = { fg = c.frost.artic_water, bold = true }

        h["NeoTreeGitAdded"] = { fg = c.aurora.green }
        h["NeoTreeGitDeleted"] = { fg = c.aurora.red }
        h["NeoTreeGitModified"] = { fg = c.aurora.yellow }
        h["NeoTreeGitUntracked"] = { fg = c.aurora.purple }
        h["NeoTreeGitConflict"] = { fg = c.aurora.orange, bold = true }
        h["NeoTreeModified"] = { fg = c.aurora.yellow, bold = true }
      end,
    })
  end,
}

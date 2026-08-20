local catppuccin = require("catppuccin")

local M = {}

function M.get_palette(flavour)
  flavour = flavour or vim.g.catppuccin_flavour or vim.g.catppuccin_flavor or vim.g.catppuccin_current_variant or "mocha"
  local colors = catppuccin.colors(flavour)
  return colors.raw
end

return M

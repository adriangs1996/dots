-- Navigate and resize across Neovim splits and Herdr panes. This loads only
-- inside Herdr; vim-tmux-navigator handles navigation elsewhere.
-- ~/.config/herdr/install-local.sh links the Herdr side from the same checkout.
-- The ctrl/alt+h/j/k/l bindings live in ~/.config/herdr/config.toml.
local local_dir = vim.env.HERDR_SPLITS_DIR or vim.fn.expand("~/sandbox/herdr-splits.nvim")
local use_local = vim.fn.isdirectory(local_dir) == 1
local spec = {
  cond = vim.env.HERDR_ENV == "1",
  event = "VeryLazy",
  config = function()
    require("herdr-splits").setup({
      auto_sync_herdr = not use_local,
    })
  end,
  keys = {
    { "<C-h>", function() require("herdr-splits").move_cursor_left() end,  desc = "Navigate left" },
    { "<C-j>", function() require("herdr-splits").move_cursor_down() end,  desc = "Navigate down" },
    { "<C-k>", function() require("herdr-splits").move_cursor_up() end,    desc = "Navigate up" },
    { "<C-l>", function() require("herdr-splits").move_cursor_right() end, desc = "Navigate right" },
    { "<M-h>", function() require("herdr-splits").resize_left() end,  desc = "Resize left" },
    { "<M-j>", function() require("herdr-splits").resize_down() end,  desc = "Resize down" },
    { "<M-k>", function() require("herdr-splits").resize_up() end,    desc = "Resize up" },
    { "<M-l>", function() require("herdr-splits").resize_right() end, desc = "Resize right" },
  },
}

if use_local then
  spec.dir = local_dir
else
  spec[1] = "lmilojevicc/herdr-splits.nvim"
  spec.build = 'lua require("herdr-splits").sync_herdr()'
end

return spec

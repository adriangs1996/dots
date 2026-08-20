local function theme_colors()
  local colors_name = vim.g.colors_name
  if not colors_name then
    return nil
  end

  if colors_name:find("^catppuccin") then
    local ok, catppuccin = pcall(require, "catppuccin")
    if ok then
      return catppuccin.colors()
    end
  elseif colors_name:find("^vesper") then
    local ok, vesper = pcall(require, "vesper")
    if ok then
      return vesper.colors()
    end
  end
end

local function set_picker_highlights()
  local c = theme_colors()
  if not c then
    return
  end

  local groups = {
    SnacksPickerMatch = { fg = c.states.warn, bold = true },
    SnacksPickerSearch = { fg = c.states.warn, bold = true },
    SnacksPickerDir = { fg = c.fg.fg2 },
    SnacksPickerPathHidden = { fg = c.fg.fg2 },
    SnacksPickerPathIgnored = { fg = c.fg.fg3 },
  }

  for group, hl in pairs(groups) do
    vim.api.nvim_set_hl(0, group, hl)
  end
end

local picker_footer_keys = { "?", "<a-h>", "<a-i>", "<a-p>", "<a-w>", "<c-q>" }

return {
  {
    "folke/snacks.nvim",
    init = function()
      local group = vim.api.nvim_create_augroup("UserSnacksPickerHighlights", { clear = true })
      vim.api.nvim_create_autocmd("ColorScheme", {
        group = group,
        callback = set_picker_highlights,
      })
      vim.api.nvim_create_autocmd("User", {
        group = group,
        pattern = "VeryLazy",
        callback = set_picker_highlights,
      })
      vim.schedule(set_picker_highlights)
    end,
    opts = function(_, opts)
      opts.picker = opts.picker or {}

      opts.picker = vim.tbl_deep_extend("force", opts.picker, {
        matcher = {
          frecency = true,
        },
        formatters = {
          file = {
            git_status_hl = false,
          },
        },
        win = {
          input = {
            keys = {
              ["?"] = { "toggle_help_input", mode = { "i", "n" }, desc = "help" },
              ["<a-h>"] = { "toggle_hidden", mode = { "i", "n" }, desc = "hidden" },
              ["<a-i>"] = { "toggle_ignored", mode = { "i", "n" }, desc = "ignored" },
              ["<a-p>"] = { "toggle_preview", mode = { "i", "n" }, desc = "preview" },
              ["<a-w>"] = { "cycle_win", mode = { "i", "n" }, desc = "cycle" },
              ["<c-q>"] = { "qflist", mode = { "i", "n" }, desc = "qflist" },
            },
          },
          list = {
            keys = {
              ["?"] = { "toggle_help_list", desc = "help" },
              ["<a-h>"] = { "toggle_hidden", desc = "hidden" },
              ["<a-i>"] = { "toggle_ignored", desc = "ignored" },
              ["<a-p>"] = { "toggle_preview", desc = "preview" },
              ["<a-w>"] = { "cycle_win", desc = "cycle" },
              ["<c-q>"] = { "qflist", desc = "qflist" },
            },
          },
          preview = {
            footer_keys = picker_footer_keys,
            footer_pos = "left",
            keys = {
              ["?"] = { "toggle_help_list", desc = "help" },
              ["<a-h>"] = { "toggle_hidden", desc = "hidden" },
              ["<a-i>"] = { "toggle_ignored", desc = "ignored" },
              ["<a-p>"] = { "toggle_preview", desc = "preview" },
              ["<a-w>"] = { "cycle_win", desc = "cycle" },
              ["<c-q>"] = { "qflist", desc = "qflist" },
            },
          },
        },
        layouts = {
          default = {
            layout = {
              box = "horizontal",
              width = 0.95,
              min_width = 120,
              height = 0.9,
              {
                box = "vertical",
                border = true,
                title = "{title} {live} {flags}   ? help",
                { win = "input", height = 1, border = "bottom" },
                { win = "list", border = "none" },
              },
              { win = "preview", title = "{preview}", border = true, width = 0.45 },
            },
          },
        },
      })
    end,
  },
}

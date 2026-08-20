return {
  "akinsho/bufferline.nvim",
  lazy = true,
  opts = function(_, opts)
    opts.options = vim.tbl_deep_extend("force", opts.options or {}, {
      separator_style = "thin",
      themable = true,
      color_icons = false,
      indicator = { style = "underline" },
      show_buffer_close_icons = true,
      show_close_icon = false,
    })

    local colors_name = vim.g.colors_name or ""
    if colors_name:find("^pierre") then
      opts.highlights = require("pierre").bufferline_highlights()
    elseif colors_name:find("^catppuccin") then
      opts.highlights = require("catppuccin").bufferline_highlights()
    elseif colors_name:find("^vesper") then
      opts.highlights = require("vesper").bufferline_highlights()
    end
  end,
}

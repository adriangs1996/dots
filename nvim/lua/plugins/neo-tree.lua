return {
  "nvim-neo-tree/neo-tree.nvim",
  opts = function(_, opts)
    opts.default_component_configs = opts.default_component_configs or {}
    opts.default_component_configs.name = vim.tbl_deep_extend("force", opts.default_component_configs.name or {}, {
      use_git_status_colors = false,
    })
  end,
}

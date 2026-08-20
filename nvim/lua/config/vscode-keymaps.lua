if vim.g.vscode then
    -- Focus file explorer in vscode
    vim.keymap.set("n", "<leader>e", ":call VSCodeNotify('workbench.view.explorer')<CR>",
        { desc = "Focus file explorer" })
    -- Focus terminal in vscode
    vim.keymap.set("n", "<leader>t", ":call VSCodeNotify('workbench.view.terminal')<CR>", { desc = "Focus terminal" })
    -- Focus search in vscode
    vim.keymap.set("n", "<leader>s", ":call VSCodeNotify('workbench.view.search')<CR>", { desc = "Focus search" })
    -- Focus output in vscode
    vim.keymap.set("n", "<leader>o", ":call VSCodeNotify('workbench.view.output')<CR>", { desc = "Focus output" })
    -- Focus debug in vscode
    vim.keymap.set("n", "<leader>d", ":call VSCodeNotify('workbench.view.debug')<CR>", { desc = "Focus debug" })
end

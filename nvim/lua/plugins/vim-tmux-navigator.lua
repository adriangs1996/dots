-- Fuera de herdr (tmux o terminal a secas) manda vim-tmux-navigator, como
-- siempre. Dentro de herdr no se carga: herdr-splits.lua toma las teclas.
return {
  "christoomey/vim-tmux-navigator",
  cond = vim.env.HERDR_ENV ~= "1",
}

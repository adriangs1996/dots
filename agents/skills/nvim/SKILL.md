---
name: nvim
description: Use it to open a herdr pane with neovim for the user to review the code.
disable-model-invocation: true
---

# Nvim

Opens nvim for the user in a herdr's pane

## Action

If user is using herdr, create a new pane and then:

- cd that pane into the session working directory, or, if working in a worktree, to the worktree or to the user specified directory if provided.
- open neovim in that pane using "nvim" without arguments.

-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua

vim.keymap.set('n', '<C-d>', '*``cgn', { noremap = true, silent = true })
vim.keymap.set('x', '<C-d>', 'y/<C-r>"<CR>``cgn', { noremap = true, silent = true })

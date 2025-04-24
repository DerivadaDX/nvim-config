-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua

-- Búsqueda rápida y reemplazo interactivo
vim.keymap.set('n', '<C-d>', '*``cgn', { noremap = true, silent = true })
vim.keymap.set('x', '<C-d>', 'y/<C-r>"<CR>``cgn', { noremap = true, silent = true })

-- Cambios en mappings predeterminados de LazyVim para debug
vim.keymap.del('n', '<leader>da')
vim.keymap.del('n', '<leader>dC')
vim.keymap.del('n', '<leader>dO')

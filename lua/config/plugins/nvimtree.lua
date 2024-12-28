require('nvim-tree').setup({
  view = {
    width = 35,
  },
  diagnostics = {
    enable = true,
    show_on_dirs = true,
  },
})

vim.api.nvim_set_keymap('n', '<C-n>', ':NvimTreeToggle<CR>', { noremap = true, silent = true })
vim.keymap.set('n', '<leader>cd', require('nvim-tree.api').tree.change_root_to_node, { noremap = true, silent = true })


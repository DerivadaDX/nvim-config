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


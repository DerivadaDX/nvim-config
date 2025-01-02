require('nvim-tree').setup({
  view = {
    width = 35,
  },
  diagnostics = {
    enable = true,
    show_on_dirs = true,
  },
  modified = {
    enable = true,
  },
  update_focused_file = {
    enable = true,
  },
})

local opts = { noremap = true, silent = true }
vim.api.nvim_set_keymap('n', '<C-n>', ':NvimTreeToggle<CR>', opts)
vim.api.nvim_set_keymap('n', '<leader>cd', ':lua require("nvim-tree.api").tree.change_root_to_node()<CR>', opts)


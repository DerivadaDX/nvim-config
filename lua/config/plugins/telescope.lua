require('telescope').setup({
  defaults = {
    mappings = {
      i = {
        ['<C-u>'] = false,
        ['<C-d>'] = false,
      },
    },
    file_ignore_patterns = {
      'node_modules',
      '%.git/',
      'latex',
    },
  },
  pickers = {
    find_files = {
      hidden = true,
    },
  },
})

local opts = { noremap = true, silent = true }

vim.api.nvim_set_keymap('n', '<C-f>', ':Telescope live_grep<CR>', opts)
vim.api.nvim_set_keymap('n', '<C-t>', ':Telescope find_files<CR>', opts)

vim.api.nvim_set_keymap('n', '<leader>gb', ':Telescope git_branches<CR>', opts)
vim.api.nvim_set_keymap('n', '<leader>gc', ':Telescope git_commits<CR>', opts)
vim.api.nvim_set_keymap('n', '<leader>gs', ':Telescope git_status<CR>', opts)

vim.api.nvim_set_keymap('n', '<leader>ld', ':Telescope diagnostics<CR>', opts)


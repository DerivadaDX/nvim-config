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

local mapping_settings = { noremap = true, silent = true }

vim.keymap.set('n', '<C-f>', ':Telescope live_grep<CR>', mapping_settings)
vim.keymap.set('n', '<C-t>', ':Telescope find_files<CR>', mapping_settings)
vim.keymap.set('n', '<leader>tgb', ':Telescope git_branches<CR>', mapping_settings)
vim.keymap.set('n', '<leader>tgc', ':Telescope git_commits<CR>', mapping_settings)
vim.keymap.set('n', '<leader>tgs', ':Telescope git_status<CR>', mapping_settings)
vim.keymap.set('n', '<leader>tld', ':Telescope diagnostics<CR>', mapping_settings)


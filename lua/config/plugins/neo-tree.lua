require('neo-tree').setup({
  source_selector = {
    winbar = true,
  },

  window = {
    mappings = {
      ['<Tab>'] = 'next_source',
      ['<S-Tab>'] = 'prev_source',
    },
  },

  filesystem = {
    filtered_items = {
      visible = true,
    },
    follow_current_file = {
      enabled = true,
    },
  },
})

vim.keymap.set('n', '<C-b>', ':Neotree toggle last<CR>', { noremap = true, silent = true })


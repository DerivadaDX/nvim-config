require('neo-tree').setup({
  source_selector = {
    winbar = true,
    sources = {
      { source = 'filesystem' },
      { source = 'buffers' },
      { source = 'git_status' },
    },
  },

  default_component_configs = {
    modified = {
      symbol = '',
      highlight = 'NeoTreeModified',
    },
    git_status = {
      symbols = {
        added = '+',
        deleted = '󰍴',
        modified = 'M',
        renamed = 'R',
        untracked = 'U',
        ignored = '',
        unstaged = '󰄱',
        staged = '',
        conflict = '',
      },
      align = 'right',
    },
  },

  window = {
    mapping_options = {
      noremap = true,
      nowait = true,
    },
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

vim.keymap.set('n', '<C-b>', ':Neotree toggle<CR>', { noremap = true, silent = true })


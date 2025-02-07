return {
  {
    'nvim-neo-tree/neo-tree.nvim',
    opts = {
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
    },
  },
}

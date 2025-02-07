local git_utils = require('plugins.lualine-nvim.git-utils')
local icons = LazyVim.config.icons

return {
  {
    'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    opts = {
      options = {
        globalstatus = true,
        component_separators = { left = '', right = '' },
        section_separators = { left = '', right = '' },
        theme = 'iceberg_dark',
      },
      sections = {
        lualine_a = { 'mode' },
        lualine_b = {
          {
            git_utils.get_sync_status,
            cond = function()
              return vim.fn.isdirectory('.git') ~= 0
            end,
          },
          'branch',
          {
            'diff',
            symbols = {
              added = icons.git.added,
              modified = icons.git.modified,
              removed = icons.git.removed,
            },
            source = function()
              local gitsigns = vim.b.gitsigns_status_dict
              if gitsigns then
                return {
                  added = gitsigns.added,
                  modified = gitsigns.changed,
                  removed = gitsigns.removed,
                }
              end
            end,
          },
          'diagnostics',
        },

        lualine_c = {
          LazyVim.lualine.root_dir(),
          { LazyVim.lualine.pretty_path() },
        },
        lualine_x = { 'encoding', 'fileformat', 'filetype' },
        lualine_y = {
          { 'progress', separator = ' ', padding = { left = 1, right = 0 } },
          { 'location', padding = { left = 0, right = 1 } },
        },
        lualine_z = {
          function()
            return ' ' .. os.date('%R')
          end,
        },
      },
    },
  },
}

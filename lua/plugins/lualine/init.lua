return {
  {
    'nvim-lualine/lualine.nvim',
    opts = {
      options = {
        globalstatus = true,
        component_separators = { left = '', right = '' },
        section_separators = { left = '', right = '' },
      },
      sections = {
        lualine_a = { 'mode' },
        lualine_b = {
          {
            require('plugins.lualine.git').get_sync_status,
            cond = function()
              return vim.fn.isdirectory('.git') ~= 0
            end,
          },
          'branch',
          'diff',
          'diagnostics',
        },

        lualine_c = {
          LazyVim.lualine.root_dir(),
          { LazyVim.lualine.pretty_path() },
        },
        lualine_x = { 'encoding', 'fileformat', 'filetype' },
        lualine_y = { 'progress' },
        lualine_z = { 'location' },
      },
    },
  },
}

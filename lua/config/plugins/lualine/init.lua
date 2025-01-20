local git = require('config.plugins.lualine.git')

require('lualine').setup({
  options = {
    globalstatus = true,
    component_separators = { left = '', right = '' },
    section_separators = { left = '', right = '', },
  },
  sections = {
    lualine_b = {
      {
        git.get_sync_status,
        cond = function() return vim.fn.isdirectory('.git') ~= 0 end
      },
      'branch',
      'diff',
    },
  },
})


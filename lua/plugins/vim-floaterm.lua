return {
  'voldikss/vim-floaterm',
  config = function()
    vim.g.floaterm_shell = 'C:\\PROGRA~1\\Git\\bin\\bash.exe'

    vim.g.floaterm_wintype = 'split'
    vim.g.floaterm_position = 'bottom'
    vim.g.floaterm_height = 0.2
  end,
  keys = {
    { '<leader>tn', ':FloatermNew<CR>', desc = 'New' },
    { '<leader>th', ':FloatermPrev<CR>', desc = 'Previous' },
    { '<leader>tl', ':FloatermNext<CR>', desc = 'Next' },
    { '<leader>tt', ':FloatermToggle<CR>', desc = 'Toggle' },
  },
}

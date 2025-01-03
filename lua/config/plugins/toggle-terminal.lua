require('plugins.toggle-terminal').setup({
  shell = 'C:\\PROGRA~1\\Git\\bin\\bash.exe',
})

vim.keymap.set('n', '<Char-241>', ':ToggleTerminal<CR>', { noremap = true, silent = true })


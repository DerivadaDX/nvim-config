require('diagnostics-loclist-plus').setup({
  allowed_filetypes = { 'javascript', 'lua' },
})

vim.keymap.set('n', '<leader>q', ':ToggleLoclist<CR>', { noremap = true, silent = true })


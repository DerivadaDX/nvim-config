require('plugins.diagnostics-loclist').setup({
  allowed_filetypes = { 'javascript', 'lua' },
})

vim.api.nvim_set_keymap('n', '<leader>q', ':ToggleLoclist<CR>', { noremap = true, silent = true })


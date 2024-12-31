require('plugins.diagnostics-loclist').setup({
  ignored_filetypes = { 'NvimTree' },
})

vim.api.nvim_set_keymap('n', '<leader>q', ':ToggleLoclist<CR>', { noremap = true, silent = true })


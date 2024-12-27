require('mason').setup()

require('lspconfig').ts_ls.setup({
  cmd = { 'typescript-language-server', '--stdio' },
  flags = {
    debounce_text_changes = 150,
  },
})


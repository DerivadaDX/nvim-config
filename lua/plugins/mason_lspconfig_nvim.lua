return {
  'mason-org/mason-lspconfig.nvim',
  opts = {
    ensure_installed = {
      'clangd',
      'cssls',
      'emmet_ls',
      'html',
      'lua_ls',
      'ts_ls',
      not vim.g.is_windows and 'gopls' or nil,
    },
  },
}

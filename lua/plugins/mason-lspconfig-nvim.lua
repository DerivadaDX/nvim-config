return {
  'williamboman/mason-lspconfig.nvim',
  opts = {
    ensure_installed = {
      'cssls',
      'emmet_ls',
      'gopls',
      'html',
      'lua_ls',
      'ts_ls',
    },
  },
}

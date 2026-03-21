local servers_utils = require('plugins.nvim_lspconfig.servers_utils')

return {
  'neovim/nvim-lspconfig',
  dependencies = { 'mason-org/mason-lspconfig.nvim' },
  opts = {
    servers = servers_utils.get_servers(),
    diagnostics = {
      virtual_text = false,
    },
  },
}

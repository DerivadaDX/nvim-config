local lsp_servers = {
  'cssls',
  'emmet_ls',
  'html',
  'lua_ls',
  'ts_ls',
}

require('mason').setup()
require('mason-lspconfig').setup({
  ensure_installed = lsp_servers,
})

local lspconfig = require('lspconfig')
local capabilities = require('config.plugins.lspconfig.capabilities')
local config_path = vim.fn.stdpath('config') .. '/lua/config/plugins/lspconfig/lsp/'

for _, lsp in ipairs(lsp_servers) do
  local config_file = config_path .. lsp .. '.lua'
  local exists_config_file = vim.fn.filereadable(config_file) ~= 0

  if exists_config_file then
    local config = dofile(config_file)
    if config then
      config.capabilities = capabilities
      lspconfig[lsp].setup(config)
    end
  else
    lspconfig[lsp].setup({ capabilities = capabilities })
  end
end

local function format_and_insert_final_newline()
  vim.lsp.buf.format({ async = false })

  local last_line = vim.fn.getline('$')
  if last_line ~= '' then
    vim.api.nvim_buf_set_lines(0, -1, -1, false, { '' })
  end
end

local mapping_settings = { noremap = true, silent = true }
vim.keymap.set('n', '<leader>kd', format_and_insert_final_newline, mapping_settings)
vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, mapping_settings)
vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, mapping_settings)

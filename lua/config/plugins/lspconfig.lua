require('mason').setup()

require('mason-lspconfig').setup({
  ensure_installed = { 'lua_ls', 'ts_ls' },
})

local basic_capabilities = vim.lsp.protocol.make_client_capabilities()
local cmp_capabilities = require('cmp_nvim_lsp').default_capabilities()
local capabilities = vim.tbl_deep_extend('force', basic_capabilities, cmp_capabilities)
capabilities.textDocument.foldingRange = {
  dynamicRegistration = false,
  lineFoldingOnly = true,
}

local lspconfig = require('lspconfig')

lspconfig.lua_ls.setup({
  capabilities = capabilities,
  settings = {
    Lua = {
      diagnostics = {
        globals = { 'vim' },
        disable = { 'missing-fields' },
      },
      runtime = {
        version = 'LuaJIT',
      },
      telemetry = {
        enable = false,
      },
      workspace = {
        library = vim.api.nvim_get_runtime_file('', true),
        checkThirdParty = false,
      },
    },
  },
})

lspconfig.ts_ls.setup({
  capabilities = capabilities,
  cmd = { 'typescript-language-server', '--stdio' },
  flags = {
    debounce_text_changes = 150,
  },
  handlers = {
    ['textDocument/publishDiagnostics'] = function(_, result, ctx)
      if result and result.diagnostics then
        result.diagnostics = vim.tbl_filter(function(diagnostic)
          return diagnostic.code ~= 80001
        end, result.diagnostics)
      end
      return vim.lsp.diagnostic.on_publish_diagnostics(_, result, ctx)
    end,
  },
})

local function format_and_insert_final_newline()
  vim.lsp.buf.format({ async = false })

  local last_line = vim.fn.getline('$')
  if last_line ~= '' then
    vim.api.nvim_buf_set_lines(0, -1, -1, false, { '' })
  end
end

vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, { noremap = true, silent = true })
vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, { noremap = true, silent = true })
vim.keymap.set('n', '<leader>kd', format_and_insert_final_newline, { noremap = true, silent = true })


require('mason').setup()

require('mason-lspconfig').setup({
  ensure_installed = { 'lua_ls', 'ts_ls' },
})

local lspconfig = require('lspconfig')

lspconfig.lua_ls.setup({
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
  cmd = { 'typescript-language-server', '--stdio' },
  flags = {
    debounce_text_changes = 150,
  },
})

local function format_and_insert_final_newline()
  vim.lsp.buf.format({ async = false })

  local last_line = vim.fn.getline('$')
  if last_line ~= '' then
    vim.api.nvim_buf_set_lines(0, -1, -1, false, { '' })
  end
end

vim.api.nvim_set_keymap('n', '<leader>rn', ':lua vim.lsp.buf.rename()<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<leader>ca', ':lua vim.lsp.buf.code_action()<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap(
  'n', '<leader>kd', '', { noremap = true, silent = true, callback = format_and_insert_final_newline })


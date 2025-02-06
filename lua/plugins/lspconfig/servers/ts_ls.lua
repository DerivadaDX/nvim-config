local config = {
  cmd = { 'typescript-language-server', '--stdio' },
  flags = {
    debounce_text_changes = 150,
  },
  init_options = {
    preferences = {
      quotePreference = 'single',
    },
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
}

return config


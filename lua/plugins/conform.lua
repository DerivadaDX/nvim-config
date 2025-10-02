return {
  'stevearc/conform.nvim',
  opts = {
    formatters_by_ft = {
      cs = { 'csharpier' },
      go = { 'goimports' },
    },
    formatters = {
      csharpier = {
        command = 'csharpier',
        args = { 'format' },
        stdin = true,
      },
    },
  },
}

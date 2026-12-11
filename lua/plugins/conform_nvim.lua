return {
  'stevearc/conform.nvim',
  opts = {
    formatters_by_ft = {
      go = not vim.g.is_windows and { 'goimports' } or nil,
      javascript = { 'prettier' },
      shell = { 'shfmt' },
      typescript = { 'prettier' },
    },
    formatters = {
      prettier = {
        condition = function(_, ctx)
          if vim.fn.executable('prettier') == 1 then
            return true
          end

          local found = vim.fs.find('node_modules/.bin/prettier', {
            upward = true,
            path = ctx.dirname,
          })[1]

          return found ~= nil and vim.fn.executable(found) == 1
        end,
      },
      shfmt = {
        prepend_args = { '-i', '2', '-ci' },
      },
    },
  },
}

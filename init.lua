vim.g.is_windows = vim.fn.has('win32') == 1

if vim.g.is_windows and not vim.env.CC and vim.fn.executable('gcc') == 1 then
  vim.env.CC = 'gcc'
end

require('config.lazy')
require('commands.pdf_utils')
require('commands.walias')

vim.g.is_windows = vim.fn.has('win32') == 1

require('config.lazy')
require('commands.pdf_utils')
require('commands.walias')

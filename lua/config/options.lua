-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
local nvim_data_path = vim.fn.stdpath('data')

vim.diagnostic.config({
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = '',
      [vim.diagnostic.severity.WARN] = '',
      [vim.diagnostic.severity.INFO] = '',
      [vim.diagnostic.severity.HINT] = '',
    },
  },
  underline = true,
  severity_sort = true,
  update_in_insert = false,
})

vim.g.ai_cmp = false

vim.opt.relativenumber = false
vim.opt.colorcolumn = '120'
vim.opt.fileencoding = 'utf-8'
vim.opt.encoding = 'utf-8'
vim.opt.listchars = { tab = '→ ', trail = '·' }
vim.opt.runtimepath:append(nvim_data_path .. '/site/')
vim.opt.spellfile = nvim_data_path .. '/site/spell/es.utf-8.add'
vim.opt.spelllang = { 'en', 'es' }

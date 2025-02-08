-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua

vim.api.nvim_create_autocmd({ 'BufWinLeave' }, {
  pattern = '*',
  command = 'mkview',
})

vim.api.nvim_create_autocmd({ 'BufWinEnter' }, {
  pattern = '*',
  command = 'silent! loadview',
})

-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua

vim.api.nvim_create_autocmd({ 'BufWinLeave' }, {
  pattern = '*',
  callback = function()
    if vim.fn.empty(vim.fn.expand('%')) == 0 then
      vim.cmd('mkview')
    end
  end,
})

vim.api.nvim_create_autocmd({ 'BufWinEnter' }, {
  pattern = '*',
  callback = function()
    if vim.fn.empty(vim.fn.expand('%')) == 0 then
      vim.cmd('silent! loadview')
    end
  end,
})

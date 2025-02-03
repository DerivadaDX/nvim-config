-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua

vim.api.nvim_create_autocmd('ColorScheme', {
  callback = function()
    vim.cmd('highlight ColorColumn guibg=#404040')
  end,
})

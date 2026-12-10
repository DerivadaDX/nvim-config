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

if not vim.g.is_windows then
  vim.api.nvim_create_autocmd({ 'BufReadPost', 'BufNewFile' }, {
    pattern = { '*.cs', '*.csproj', '*.sln', '*.slnx' },
    callback = function()
      vim.keymap.set('n', '<leader>cb', function()
        require('easy-dotnet').build_solution_quickfix()
      end, { buffer = true, desc = 'Build Solution' })
    end,
  })
end

vim.api.nvim_create_autocmd({ 'BufReadPost', 'BufNewFile' }, {
  pattern = '*.tex',
  callback = function()
    vim.keymap.set('n', '<leader>cb', function()
      vim.cmd('CompilarPdf')
    end, { buffer = true, desc = 'Compilar PDF' })
  end,
})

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

vim.api.nvim_create_autocmd('FileType', {
  pattern = 'cs',
  callback = function()
    vim.keymap.set('n', '<leader>cb', function()
      vim.notify('Building...', vim.log.levels.INFO)

      vim.system({ 'dotnet', 'build' }, { cwd = vim.fn.getcwd(), text = true }, function(result)
        if result.code == 0 then
          vim.notify('Build successful!', vim.log.levels.INFO)
        else
          vim.notify('Build failed!\n' .. result.stdout, vim.log.levels.ERROR)
        end
      end)
    end, { buffer = true, desc = 'Build' })
  end,
})

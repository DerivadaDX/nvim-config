function ToggleTerminal()
  local has_terminal = false

  for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
    local buftype = vim.bo[bufnr].buftype or 'undefined'
    if buftype == 'terminal' then
      has_terminal = true
      break
    end
  end

  if has_terminal then
    for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
      if vim.bo[bufnr].buftype == 'terminal' then
        vim.api.nvim_buf_delete(bufnr, {force = true})
      end
    end
  else
    vim.cmd('10split')
    vim.cmd('terminal')
  end
end

vim.api.nvim_create_user_command('ToggleTerminal', ToggleTerminal, {})


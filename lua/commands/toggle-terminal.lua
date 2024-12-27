local function toggle_terminal()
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
    vim.cmd('terminal C:\\PROGRA~1\\Git\\bin\\bash.exe')
  end
end

vim.api.nvim_create_user_command('ToggleTerminal', toggle_terminal, {})

vim.api.nvim_set_keymap('n', '<Char-241>', ':ToggleTerminal<CR>', { noremap = true, silent = true })


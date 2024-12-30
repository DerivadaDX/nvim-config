local M = {}

local group_name = 'ToggleTerminal'

local config = {
  height = 10,
  auto_insert = true,
  position = 'bottom',
  shell = vim.o.shell,
  close_on_exit = true,
}

local state = {
  bufnr = nil,
  last_dir = nil
}

local function get_split_cmd()
  local split_cmd = config.position == 'top'
      and string.format('topleft %dsplit', config.height)
      or string.format('botright %dsplit', config.height)
  return split_cmd
end

local function create_autocmds()
  local group = vim.api.nvim_create_augroup(group_name, { clear = true })
  vim.api.nvim_create_autocmd('TermClose', {
    group = group,
    buffer = state.bufnr,
    callback = function()
      vim.schedule(function()
        vim.api.nvim_buf_delete(state.bufnr, { force = true })
        state.bufnr = nil
      end)
    end,
  })
end

local function create_terminal()
  local split_cmd = get_split_cmd()
  vim.cmd(split_cmd)

  local terminal_cmd = string.format('terminal %s', config.shell)
  vim.cmd(terminal_cmd)

  state.bufnr = vim.api.nvim_get_current_buf()
  local current_bufnr = state.bufnr

  vim.bo[current_bufnr].buflisted = false
  vim.bo[current_bufnr].filetype = group_name

  if config.auto_insert then
    vim.cmd('startinsert')
  end

  state.last_dir = vim.fn.getcwd()
  if config.close_on_exit then
    create_autocmds()
  end
end

local function toggle()
  local is_buf_valid = state.bufnr and vim.api.nvim_buf_is_valid(state.bufnr)
  if not is_buf_valid then
    create_terminal()
    return
  end

  local win_ids = vim.fn.win_findbuf(state.bufnr)
  local has_visible_window = #win_ids > 0

  if has_visible_window then
    local win_id = win_ids[1]
    vim.api.nvim_win_hide(win_id)
    return
  end

  local ok = pcall(function()
    local split_cmd = get_split_cmd()
    vim.cmd(split_cmd)
  end)

  if not ok then
    vim.notify('Error al crear la ventana de terminal', vim.log.levels.ERROR)
    return
  end

  local current_win = vim.api.nvim_get_current_win()
  vim.api.nvim_win_set_buf(current_win, state.bufnr)

  local cwd = vim.fn.getcwd()
  local last_dir = state.last_dir

  if last_dir and cwd ~= last_dir then
    vim.cmd('lcd ' .. last_dir)
  end

  if config.auto_insert then
    vim.cmd('startinsert')
  end
end

function M.setup(opts)
  if opts then
    config = vim.tbl_deep_extend('force', config, opts)
  end

  vim.keymap.set('t', '<Esc>', [[<C-\><C-n>]], { buffer = state.bufnr, desc = 'Exit terminal mode' })

  vim.api.nvim_create_user_command('ToggleTerminal', toggle, {})
end

return M


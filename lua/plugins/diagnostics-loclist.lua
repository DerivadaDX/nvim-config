local M = {}
local LOCLIST_FILETYPE = 'qf'
local REQUIRED_IGNORED_FILETYPES = { LOCLIST_FILETYPE }

local user_wants_visible = false

local config = {
  update_delay = 750,
  ignored_filetypes = {},
  diagnostic_opts = {
    open = false,
    severity = {
      min = vim.diagnostic.severity.HINT,
      max = vim.diagnostic.severity.ERROR
    }
  }
}

local function get_filetpye(win_id)
  local filetype = vim.fn.getwinvar(win_id, '&filetype')
  return filetype
end

local function is_loclist_visible()
  local win_ids = vim.api.nvim_list_wins()
  local win_filetypes = vim.tbl_map(get_filetpye, win_ids)
  local is_visible = vim.tbl_contains(win_filetypes, LOCLIST_FILETYPE)
  return is_visible
end

local function should_ignore_buffer(buffer)
  local buffer_filetype = vim.bo[buffer].filetype
  local is_required_ignored_filetype = vim.tbl_contains(REQUIRED_IGNORED_FILETYPES, buffer_filetype)
  local is_config_ignored_filetype = vim.tbl_contains(config.ignored_filetypes, buffer_filetype)
  local should_ignore = is_required_ignored_filetype or is_config_ignored_filetype
  return should_ignore
end

local function update_loclist()
  vim.schedule(function()
    local current_window = vim.api.nvim_get_current_win()

    local current_buffer = vim.api.nvim_get_current_buf()
    local should_ignore = should_ignore_buffer(current_buffer)
    if should_ignore then
      return
    end

    local was_visible = is_loclist_visible()

    vim.diagnostic.setloclist({
      open = config.diagnostic_opts.open,
      severity = config.diagnostic_opts.severity,
    })

    local items = vim.fn.getloclist(0, { size = true }).size
    if items == 0 and was_visible then
      vim.cmd.lclose()
      vim.notify(
        '[diagnostics-loclist]: Window closed. It will automatically appear when diagnostics are available.',
        vim.log.levels.INFO)
      return
    end

    if user_wants_visible and not was_visible then
      vim.cmd.lwindow()
    end

    if vim.api.nvim_win_is_valid(current_window) then
      vim.api.nvim_set_current_win(current_window)
    end
  end)
end

local function toggle_loclist()
  update_loclist()

  local was_visible = is_loclist_visible()
  user_wants_visible = not was_visible

  if user_wants_visible then
    local items = vim.fn.getloclist(0, { size = true }).size
    if items == 0 then
      vim.notify(
        '[diagnostics-loclist]: The window will automatically appear when diagnostics are available.',
        vim.log.levels.INFO)
      return
    end
  else
    vim.cmd.lclose()
  end
end

function M.setup(opts)
  if opts then
    config = vim.tbl_deep_extend('force', config, opts)
  end

  vim.api.nvim_create_user_command('ToggleLoclist', toggle_loclist, {})

  local timer
  vim.api.nvim_create_autocmd({
      'BufEnter',
      'CursorHold',
      'TextChanged',
      'TextChangedI',
    },
    {
      group = vim.api.nvim_create_augroup('LocationListUpdate', { clear = true }),
      callback = function()
        if timer then
          timer:stop()
        end
        timer = vim.defer_fn(update_loclist, config.update_delay)
      end,
    })
end

return M


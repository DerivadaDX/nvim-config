local M = {}

local user_wants_visible = false

local config = {
  update_delay = 750,
  diagnostic_opts = {
    open = false,
    severity = {
      min = vim.diagnostic.severity.HINT,
      max = vim.diagnostic.severity.ERROR
    }
  }
}

local function is_loclist_visible()
  return vim.tbl_contains(
    vim.tbl_map(
      function(win) return vim.fn.getwinvar(win, '&filetype') end,
      vim.api.nvim_list_wins()
    ),
    'qf'
  )
end

local function update_loclist()
  vim.schedule(function()
    local current_window = vim.api.nvim_get_current_win()
    local was_visible = is_loclist_visible()

    vim.diagnostic.setloclist(config.diagnostic_opts)

    local items = vim.fn.getloclist(0, { size = true }).size
    if items == 0 then
      vim.cmd.lclose()
      if was_visible then
        vim.notify("Location list cerrada: no hay diagnósticos para mostrar", vim.log.levels.INFO)
      end
      return
    end

    if user_wants_visible and not is_loclist_visible() then
      vim.cmd.lwindow()
    elseif not user_wants_visible and is_loclist_visible() then
      vim.cmd.lclose()
    end

    if vim.api.nvim_win_is_valid(current_window) then
      vim.api.nvim_set_current_win(current_window)
    end
  end)
end

local function toggle_loclist()
  local was_visible = is_loclist_visible()
  user_wants_visible = not was_visible

  if user_wants_visible then
    local items = vim.fn.getloclist(0, { size = true }).size
    if items == 0 then
      vim.notify("No se puede abrir la location list: no hay diagnósticos disponibles", vim.log.levels.WARN)
      return
    end
  end

  update_loclist()
end

function M.setup(opts)
  if opts then
    config = vim.tbl_deep_extend("force", config, opts)
  end

  vim.api.nvim_create_user_command('ToggleLoclist', toggle_loclist, {
    desc = "Toggle diagnostic location list"
  })

  vim.api.nvim_set_keymap('n', '<leader>q', ':ToggleLoclist<CR>', {
    noremap = true,
    silent = true
  })

  local timer
  vim.api.nvim_create_autocmd({ 'TextChanged', 'TextChangedI' }, {
    group = vim.api.nvim_create_augroup('LocationListUpdate', { clear = true }),
    callback = function()
      if timer then
        timer:stop()
      end
      timer = vim.defer_fn(update_loclist, config.update_delay)
    end,
    desc = "Update location list on text change"
  })
end

return M

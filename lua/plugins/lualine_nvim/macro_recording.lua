local M = {}

function M.get_status()
  local recording_register = vim.fn.reg_recording()
  if recording_register == '' then
    return ''
  end

  return 'REC @' .. recording_register
end

return M

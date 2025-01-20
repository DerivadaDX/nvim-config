local Job = require('plenary.job')

local M = {}

local TTL_SECONDS = 10
local SYMBOLS = {
  unpulled = '⤓',
  unpushed = '⤒',
  error = '✗',
}

local function build_git_status(unpulled, unpushed)
  local status = string.format('%s%d %s%d',
    SYMBOLS.unpulled, unpulled,
    SYMBOLS.unpushed, unpushed
  )
  return status
end

local cache = {
  status = build_git_status(0, 0),
  last_update = 0
}

local function run_git_command(args)
  local job = Job:new({
    command = 'git',
    args = args,
    on_stderr = function(_, data)
      local has_error_data = data and #data > 0
      if has_error_data then
        vim.schedule(function()
          vim.notify('Git error: ' .. data, vim.log.levels.ERROR)
        end)
      end
    end,
  })
  return job
end

function M.sync_status()
  local current_time = os.time()
  local cache_is_valid = current_time - cache.last_update <= TTL_SECONDS

  if cache_is_valid then
    local cached_status = cache.status
    return cached_status
  end

  local unpulled_job = run_git_command({ 'rev-list', '--count', 'HEAD..origin/main' })
  local unpushed_job = run_git_command({ 'rev-list', '--count', 'origin/main..HEAD' })

  unpulled_job:start()
  unpushed_job:start()

  local ok, unpulled = pcall(function()
    local result = tonumber(unpulled_job:result()[1]) or 0
    return result
  end)

  local ok2, unpushed = pcall(function()
    local result = tonumber(unpushed_job:result()[1]) or 0
    return result
  end)

  local commands_succeeded = ok and ok2
  local status

  if commands_succeeded then
    status = build_git_status(unpulled, unpushed)
  else
    status = SYMBOLS.error
  end

  cache.status = status
  cache.last_update = current_time

  return status
end

return M


local Job = require('plenary.job')

local TTL_SECONDS = 10
local SYMBOLS = {
  unpulled = '⤓',
  unpushed = '⤒',
  error = '✗',
}

local function get_current_branch()
  local result = nil
  local job = Job:new({
    command = 'git',
    args = { 'branch', '--show-current' },
    on_exit = function(j)
      local output = j:result()
      result = output[1]
    end,
  })
  job:sync()
  return result
end

local function build_sync_status(unpulled, unpushed)
  local status = string.format('%s%d %s%d',
    SYMBOLS.unpulled, unpulled,
    SYMBOLS.unpushed, unpushed
  )
  return status
end

local cache = {
  status = build_sync_status(0, 0),
  last_update = 0
}

local function run_git_command(args)
  local result = nil
  local job = Job:new({
    command = 'git',
    args = args,
    on_exit = function(j)
      local output = j:result()
      result = tonumber(output[1]) or 0
    end,
  })

  job:sync()
  return result
end

local function sync_status()
  local current_time = os.time()
  local cache_is_valid = current_time - cache.last_update <= TTL_SECONDS

  if cache_is_valid then
    local cached_status = cache.status
    return cached_status
  end

  local current_branch = get_current_branch()
  local origin_branch = 'origin/' .. current_branch

  local unpulled = run_git_command({ 'rev-list', '--count', 'HEAD..' .. origin_branch })
  local unpushed = run_git_command({ 'rev-list', '--count', origin_branch .. '..HEAD' })

  local commands_succeeded = unpulled ~= nil and unpushed ~= nil
  local status

  if commands_succeeded then
    status = build_sync_status(unpulled, unpushed)
  else
    status = SYMBOLS.error
  end

  cache.status = status
  cache.last_update = current_time

  return status
end

return {
  sync_status = sync_status
}


local Job = require('plenary.job')

local TTL_SECONDS = 10
local SYMBOLS = {
  unpulled = '⤓',
  unpushed = '⤒',
  error = '✗',
  no_remote = '⤒⤒',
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

local function has_remote_branch(branch)
  local result = nil
  local job = Job:new({
    command = 'git',
    args = { 'rev-parse', '--verify', 'origin/' .. branch },
    on_exit = function(j)
      result = j.code == 0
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

local function get_sync_status()
  local current_time = os.time()
  local cache_is_valid = current_time - cache.last_update <= TTL_SECONDS

  if cache_is_valid then
    local cached_status = cache.status
    return cached_status
  end

  local current_branch = get_current_branch()
  local remote_exists = has_remote_branch(current_branch)

  local status
  if not remote_exists then
    status = SYMBOLS.no_remote
  else
    local origin_branch = 'origin/' .. current_branch
    local unpulled = run_git_command({ 'rev-list', '--count', 'HEAD..' .. origin_branch })
    local unpushed = run_git_command({ 'rev-list', '--count', origin_branch .. '..HEAD' })

    local commands_succeeded = unpulled ~= nil and unpushed ~= nil

    if commands_succeeded then
      status = build_sync_status(unpulled, unpushed)
    else
      status = SYMBOLS.error
    end
  end

  cache.status = status
  cache.last_update = current_time

  return status
end

return {
  get_sync_status = get_sync_status
}


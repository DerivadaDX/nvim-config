local TTL_SECONDS = 10
local SYMBOLS = {
  unpulled = '⤓',
  unpushed = '⤒',
  error = '✗',
  no_remote = '⤒⤒',
  loading = '󰔟',
}

local cache = {
  status = SYMBOLS.loading,
  last_update = 0,
  is_refreshing = false,
}

local function finish_refresh(status)
  cache.status = status
  cache.last_update = os.time()
  cache.is_refreshing = false
end

local function run_git(args, on_done)
  local command = vim.list_extend({ 'git' }, args)
  local scheduled_on_done = vim.schedule_wrap(on_done)
  local spawned = pcall(vim.system, command, { text = true }, scheduled_on_done)
  if not spawned then
    finish_refresh(SYMBOLS.error)
  end
end

local function build_sync_status(unpulled, unpushed)
  local status = string.format('%s%d %s%d', SYMBOLS.unpulled, unpulled, SYMBOLS.unpushed, unpushed)
  return status
end

local function count_commits(origin_branch)
  run_git({ 'rev-list', '--left-right', '--count', 'HEAD...' .. origin_branch }, function(result)
    local unpushed, unpulled = (result.stdout or ''):match('^(%d+)%s+(%d+)')
    local command_succeeded = result.code == 0 and unpushed ~= nil

    if command_succeeded then
      local unpulled_count = tonumber(unpulled)
      local unpushed_count = tonumber(unpushed)
      local status = build_sync_status(unpulled_count, unpushed_count)
      finish_refresh(status)
    else
      finish_refresh(SYMBOLS.error)
    end
  end)
end

local function check_remote_branch(branch)
  local origin_branch = 'origin/' .. branch
  run_git({ 'rev-parse', '--verify', '--quiet', origin_branch }, function(result)
    local remote_exists = result.code == 0
    if not remote_exists then
      finish_refresh(SYMBOLS.no_remote)
      return
    end

    count_commits(origin_branch)
  end)
end

local function refresh_sync_status()
  cache.is_refreshing = true

  run_git({ 'branch', '--show-current' }, function(result)
    local current_branch = vim.trim(result.stdout or '')
    check_remote_branch(current_branch)
  end)
end

local M = {}

function M.get_sync_status()
  local current_time = os.time()
  local cache_is_valid = current_time - cache.last_update <= TTL_SECONDS

  if not cache_is_valid and not cache.is_refreshing then
    refresh_sync_status()
  end

  return cache.status
end

return M

local Job = require('plenary.job')

local TEN_SECONDS = 10

local git_status_cache = {
  status = '⤓0 ⤒0',
  last_update = 0,
}

local function run_git_command(args)
  local result = nil

  Job:new({
    command = 'git',
    args = args,
    on_exit = function(job)
      local output = job:result()
      result = tonumber(output[1]) or 0
    end,
  }):sync()

  return result
end

local function git_sync_status()
  local current_time_in_seconds = os.time()

  if current_time_in_seconds - git_status_cache.last_update > TEN_SECONDS then
    local unpulled = run_git_command({ 'rev-list', '--count', 'HEAD..origin/main' })
    local unpushed = run_git_command({ 'rev-list', '--count', 'origin/main..HEAD' })

    if unpulled ~= nil and unpushed ~= nil then
      git_status_cache.status = string.format('⤓%d ⤒%d', unpulled, unpushed)
    else
      git_status_cache.status = 'ERROR'
    end

    git_status_cache.last_update = current_time_in_seconds
  end

  return git_status_cache.status
end

require('lualine').setup({
  options = {
    globalstatus = true,
    component_separators = { left = '', right = '' },
    section_separators = { left = '', right = '', },
  },
  sections = {
    lualine_b = {
      {
        git_sync_status,
        cond = function() return vim.fn.isdirectory('.git') ~= 0 end
      },
      'branch',
      'diff',
    },
  },
})


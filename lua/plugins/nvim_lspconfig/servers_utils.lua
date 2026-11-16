local scan = require('plenary.scandir')

local M = {}

M.servers_path = 'plugins.nvim_lspconfig.servers'

function M.get_servers()
  local servers = {}
  local files = scan.scan_dir(vim.fn.stdpath('config') .. '/lua/' .. M.servers_path:gsub('%.', '/'), { depth = 1 })

  for _, file in ipairs(files) do
    local server = file:gsub('\\', '/'):match('([^/]+)%.lua$')
    if server and not (server == 'gopls' and vim.g.is_windows) then
      local ok, config = pcall(require, M.servers_path .. '.' .. server)
      if ok and type(config) == 'table' then
        servers[server] = config
      end
    end
  end

  return servers
end

return M

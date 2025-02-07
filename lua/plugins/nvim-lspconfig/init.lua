local scan = require('plenary.scandir')

local servers = {}

local servers_path = 'plugins.nvim-lspconfig.servers'
local files = scan.scan_dir(vim.fn.stdpath('config') .. '/lua/' .. servers_path:gsub('%.', '/'), { depth = 1 })

for _, file in ipairs(files) do
  local server = file:match('([^/]+)%.lua$')
  if server then
    local ok, config = pcall(require, servers_path .. '.' .. server)
    if ok and type(config) == 'table' then
      servers[server] = config
    end
  end
end

return {
  'neovim/nvim-lspconfig',
  dependencies = { 'williamboman/mason-lspconfig.nvim' },
  opts = {
    servers = servers,
    diagnostics = {
      virtual_text = false,
    },
  },
}

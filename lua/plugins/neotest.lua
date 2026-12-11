return {
  'nvim-neotest/neotest',
  dependencies = {
    { 'fredrikaverpil/neotest-golang', enabled = not vim.g.is_windows },
    { 'GustavEikaas/easy-dotnet.nvim', enabled = not vim.g.is_windows },
  },
  opts = function(_, opts)
    local detectors = {
      {
        matches = function(path)
          if vim.g.is_windows then
            return false
          end
          local dotnet_root = vim.fs.find(function(name)
            return name:match('%.slnx?$') ~= nil or name:match('%.csproj$') ~= nil
          end, { upward = true, path = path, limit = 1 })
          return #dotnet_root > 0
        end,
        adapter = function()
          return require('easy-dotnet.neotest')
        end,
      },
      {
        matches = function(path)
          if vim.g.is_windows then
            return false
          end
          local go_mod_found = vim.fn.findfile('go.mod', path .. ';') ~= ''
          return go_mod_found
        end,
        adapter = function()
          return require('neotest-golang')({
            runner = 'gotestsum',
            go_test_args = { '-v', '-count=1' },
          })
        end,
      },
    }

    opts.adapters = {}

    local cwd = vim.uv.cwd() or ''
    for _, detector in ipairs(detectors) do
      if detector.matches(cwd) then
        table.insert(opts.adapters, detector.adapter())
        return opts
      end
    end

    return opts
  end,
}

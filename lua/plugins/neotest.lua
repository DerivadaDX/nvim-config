return {
  'nvim-neotest/neotest',
  dependencies = {
    { 'fredrikaverpil/neotest-golang', enabled = not vim.g.is_windows },
    'Nsidorenco/neotest-vstest',
  },
  opts = function(_, opts)
    local detectors = {
      {
        matches = function(path)
          local has_solution = vim.fn.globpath(path, '*.sln') ~= ''
          local has_project = vim.fn.globpath(path, '*.csproj') ~= ''
          return has_solution or has_project
        end,
        adapter = function()
          return require('neotest-vstest')()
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

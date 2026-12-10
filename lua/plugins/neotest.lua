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
          local adapter = require('easy-dotnet.neotest')

          -- easy-dotnet solo mapea carpetas de proyecto o con nombre de namespace. Para otras carpetas (por ejemplo,
          -- `tests/`) envía la ruta como nodo y el servidor nunca ejecuta nada. Devolver nil hace que neotest
          -- ejecute los hijos por separado.
          return setmetatable({
            build_spec = function(args)
              local spec = adapter.build_spec(args)
              local position = args.tree:data()
              if spec and position.type == 'dir' and spec.context.node_id == position.id then
                return nil
              end
              return spec
            end,
          }, { __index = adapter })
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

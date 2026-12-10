local function dotnet(method)
  return function()
    require('easy-dotnet')[method]()
  end
end

return {
  'GustavEikaas/easy-dotnet.nvim',
  enabled = not vim.g.is_windows,
  dependencies = { 'nvim-lua/plenary.nvim' },
  ft = { 'cs', 'solution' },
  cmd = 'Dotnet',
  keys = {
    -- Compilación
    { '<leader>Nb', dotnet('build_solution_quickfix'), desc = 'Build Solution' },
    { '<leader>NB', dotnet('build_quickfix'), desc = 'Build Project' },
    { '<leader>Nc', dotnet('clean'), desc = 'Clean' },
    { '<leader>NR', dotnet('restore'), desc = 'Restore' },

    -- Ejecución
    { '<leader>Nr', dotnet('run'), desc = 'Run Project' },
    { '<leader>Nw', dotnet('watch'), desc = 'Watch Project' },
    { '<leader>Nq', dotnet('stop'), desc = 'Stop' },
    { '<leader>Nt', dotnet('terminal_toggle'), desc = 'Toggle Terminal' },

    -- Paquetes NuGet
    { '<leader>Na', dotnet('add_package'), desc = 'Add Package' },
    { '<leader>Nd', dotnet('remove_package'), desc = 'Remove Package' },
    { '<leader>Nu', dotnet('outdated'), desc = 'Outdated Packages' },

    -- Creación
    { '<leader>Nn', dotnet('new'), desc = 'New Item/Project' },

    -- Diagnósticos
    { '<leader>Ne', dotnet('diagnostic_errors'), desc = 'Workspace Errors' },
    { '<leader>NE', dotnet('diagnostic_warnings'), desc = 'Workspace Errors/Warnings' },
  },
  opts = {
    test_runner = {
      neotest_integration = true,
    },
  },
}

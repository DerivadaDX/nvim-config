local function dap(method)
  return function()
    require('dap')[method]()
  end
end

return {
  'mfussenegger/nvim-dap',

  keys = {
    { '<leader>dc', dap('run_to_cursor'), desc = 'Run to Cursor' },
    { '<leader>dd', dap('step_over'), desc = 'Step Over' },
    { '<leader>dD', dap('continue'), desc = 'Run Debug' },
  },
}

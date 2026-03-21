return {
  'mfussenegger/nvim-dap',

  keys = {
    { '<leader>dc', require('dap').run_to_cursor, desc = 'Run to Cursor' },
    { '<leader>dd', require('dap').step_over, desc = 'Step Over' },
    { '<leader>dD', require('dap').continue, desc = 'Run Debug' },
  },
}

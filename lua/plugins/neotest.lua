return {
  {
    'nvim-neotest/neotest',
    dependencies = {
      { 'fredrikaverpil/neotest-golang', ft = 'go' },
      { 'Nsidorenco/neotest-vstest', ft = 'cs' },
    },
    opts = {
      adapters = {
        ['neotest-golang'] = {
          runner = 'gotestsum',
          go_test_args = { '-v', '-count=1' },
        },
        ['neotest-vstest'] = {},
      },
    },
  },
}

return {
  {
    'nvim-neotest/neotest',
    dependencies = {
      'fredrikaverpil/neotest-golang',
    },
    opts = {
      adapters = {
        ['neotest-golang'] = {
          runner = 'gotestsum',
          go_test_args = { '-v', '-count=1' },
        },
      },
    },
  },
}

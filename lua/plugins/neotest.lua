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
        },
      },
    },
  },
}

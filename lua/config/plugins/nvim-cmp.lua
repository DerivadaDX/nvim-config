local cmp = require('cmp')
require('luasnip.loaders.from_vscode').lazy_load()

local common_mappings = {
  ['<C-e>'] = cmp.mapping.abort(),
  ['<CR>'] = cmp.mapping.confirm({ select = true }),
  ['<Up>'] = cmp.mapping(cmp.mapping.select_prev_item(), { 'i', 'c' }),
  ['<Down>'] = cmp.mapping(cmp.mapping.select_next_item(), { 'i', 'c' }),
}

cmp.setup({
  snippet = {
    expand = function(args)
      require('luasnip').lsp_expand(args.body)
    end,
  },
  mapping = cmp.mapping.preset.insert(common_mappings),
  sources = cmp.config.sources({
    { name = 'nvim_lsp' },
    { name = 'luasnip' },
  }, {
    { name = 'buffer' },
    { name = 'path' },
  })
})

cmp.setup.cmdline({ '/', '?' }, {
  mapping = cmp.mapping.preset.cmdline(common_mappings),
  sources = cmp.config.sources({
    { name = 'buffer' },
  })
})


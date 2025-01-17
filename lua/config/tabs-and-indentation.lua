local DEFAULT_TAB_SIZE = 4

local tab_sizes = {
  csharp = 4,
  css = 2,
  html = 2,
  javascript = 2,
  json = 2,
  jsonc = 2,
  lua = 2,
  markdown = 4,
  typescript = 2,
}

vim.api.nvim_create_autocmd('FileType', {
  pattern = vim.tbl_keys(tab_sizes),
  callback = function(args)
    local tab_size = tab_sizes[args.match] or DEFAULT_TAB_SIZE
    vim.bo.tabstop = tab_size
    vim.bo.shiftwidth = tab_size
    vim.bo.softtabstop = tab_size
    vim.bo.expandtab = true
  end,
})


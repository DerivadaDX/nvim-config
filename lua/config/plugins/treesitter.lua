require('nvim-treesitter.configs').setup({
  ensure_installed = {
    'javascript',
    'lua',
    'markdown',
    'markdown_inline',
    'r'
  },
  highlight = {
    enable = true,
    additional_vim_regex_highlighting = false,
  },
  indent = {
    enable = true,
  },
})


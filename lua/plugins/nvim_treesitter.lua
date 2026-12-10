return {
  'nvim-treesitter/nvim-treesitter',
  opts = {
    ensure_installed = not vim.g.is_windows and { 'c_sharp' } or {},
  },
}

-- ==============================
--            Plugins
-- ==============================
vim.cmd([[
  call plug#begin('~/.vim/plugged')

  Plug 'nvim-neo-tree/neo-tree.nvim'
  Plug 'MunifTanjim/nui.nvim'
  Plug 'nvim-tree/nvim-web-devicons'
  Plug 'Mofiqul/vscode.nvim'
  Plug 'github/copilot.vim'
  Plug 'nvim-treesitter/nvim-treesitter'
  Plug 'neovim/nvim-lspconfig'
  Plug 'williamboman/mason.nvim'
  Plug 'williamboman/mason-lspconfig.nvim'
  Plug 'lukas-reineke/indent-blankline.nvim'
  Plug 'nvim-lualine/lualine.nvim'
  Plug 'nvim-telescope/telescope.nvim'
  Plug 'nvim-lua/plenary.nvim'
  Plug 'matze/vim-move'
  Plug 'mg979/vim-visual-multi'
  Plug 'DerivadaDX/diagnostics-loclist-plus.nvim'
  Plug 'kevinhwang91/nvim-ufo', { 'do': 'make' }
  Plug 'kevinhwang91/promise-async'
  Plug 'luukvbaal/statuscol.nvim'
  Plug 'hrsh7th/nvim-cmp'
  Plug 'hrsh7th/cmp-nvim-lsp'
  Plug 'hrsh7th/cmp-buffer'
  Plug 'hrsh7th/cmp-path'
  Plug 'L3MON4D3/LuaSnip'
  Plug 'saadparwaiz1/cmp_luasnip'
  Plug 'rmagatti/auto-session'
  Plug 'lewis6991/gitsigns.nvim'
  Plug 'voldikss/vim-floaterm'

  call plug#end()
]])

-- ==============================
--        Carga de configs
-- ==============================
vim.g.mapleader = ' '

require('config.diagnostic')
require('config.tabs-and-indentation')
require('config.plugins.neo-tree')
require('config.plugins.copilot')
require('config.plugins.treesitter')
require('config.plugins.lspconfig')
require('config.plugins.indent-blankline')
require('config.plugins.lualine')
require('config.plugins.telescope')
require('config.plugins.vim-visual-multi')
require('config.plugins.diagnostics-loclist-plus')
require('config.plugins.toggle-terminal')
require('config.plugins.nvim-ufo')
require('config.plugins.statuscol')
require('config.plugins.nvim-cmp')
require('config.plugins.auto-session')
require('config.plugins.gitsigns')
require('config.plugins.vim-floaterm')

-- ==============================
--       Carga de commands
-- ==============================
require('commands.pdf-utils')

-- ==============================
--         Configuración
-- ==============================
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.encoding = 'utf-8'
vim.opt.fileencoding = 'utf-8'
vim.opt.cursorline = true
vim.opt.clipboard = 'unnamedplus'
vim.opt.termguicolors = true
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.list = true
vim.opt.listchars = { tab = '→ ', trail = '·' }
vim.opt.background = 'dark'
vim.opt.colorcolumn = '120'

vim.cmd('syntax on')
vim.cmd('filetype plugin indent on')
vim.cmd('colorscheme vscode')
vim.cmd('highlight ColorColumn guibg=#404040')

vim.keymap.set('t', '<Esc>', '<C-\\><C-n>')


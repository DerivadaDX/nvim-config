-- ==============================
--     Plugins (via vim-plug)
-- ==============================
vim.cmd [[
  call plug#begin('~/.vim/plugged')

  Plug 'nvim-tree/nvim-tree.lua'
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
  Plug 'tpope/vim-fugitive'
  Plug 'matze/vim-move'
  Plug 'mg979/vim-visual-multi'

  call plug#end()
]]

-- ==============================
--        Configuraciones
-- ==============================
vim.g.mapleader = ' '

require('configs.diagnostic')

require('plugins.nvimtree')
require('plugins.treesitter')
require('plugins.mason-lsp')
require('plugins.indent-blankline')
require('plugins.lualine')
require('plugins.telescope')
require('plugins.fugitive')
require('plugins.vim-visual-multi')

-- ==============================
--     Comandos personalizados
-- ==============================
require('commands.pdf-utils')
require('commands.toggle-terminal')

-- ==============================
--     Configuración general
-- ==============================
vim.opt.number = true                              -- Mostrar números de línea
vim.opt.relativenumber = true                      -- Números relativos para moverte rápido
vim.opt.encoding = 'utf-8'                         -- Habilitar UTF-8 para codificación de texto
vim.opt.fileencoding = 'utf-8'                     -- Codificación de archivos en UTF-8
vim.opt.tabstop = 4                                -- Ancho de tabulador en espacios
vim.opt.shiftwidth = 4                             -- Ancho de sangría automática en espacios
vim.opt.expandtab = true                           -- Convertir tabs en espacios al insertar
vim.opt.cursorline = true                          -- Resaltar la línea actual del cursor
vim.opt.clipboard = 'unnamedplus'                  -- Usar el portapapeles del sistema operativo
vim.opt.termguicolors = true                       -- Habilitar soporte para colores verdaderos
vim.opt.splitright = true                          -- Abrir divisiones verticales nuevas a la derecha
vim.opt.splitbelow = true                          -- Abrir divisiones horizontales nuevas abajo
vim.opt.list = true                                -- Mostrar caracteres no imprimibles
vim.opt.listchars = { tab = '→ ', trail = '·' }    -- Configurar visualización de tabulaciones y espacios finales

vim.cmd 'syntax on'                                -- Habilitar resaltado de sintaxis
vim.cmd 'filetype plugin indent on'                -- Habilitar detección automática de tipo de archivo
vim.cmd 'autocmd WinEnter * setlocal winfixheight' -- Fijar altura de la ventana actual para evitar redimensionamiento

-- ==============================
--     Esquema de colores
-- ==============================
vim.opt.background = 'dark'                        -- Configurar esquema de colores oscuro
vim.cmd 'colorscheme vscode'                       -- Definir esquema de colores
vim.opt.colorcolumn = '120'                        -- Setea una línea vertical en la columna 120
vim.cmd 'highlight ColorColumn guibg=#404040'      -- Resaltar la columna de los 120 caracteres


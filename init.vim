" ==============================
"     Plugins (via vim-plug)
" ==============================
call plug#begin('~/.vim/plugged')

Plug 'nvim-tree/nvim-tree.lua'                   " Explorador de archivos
Plug 'nvim-tree/nvim-web-devicons'               " Íconos para nvim-tree
Plug 'Mofiqul/vscode.nvim'                       " Esquema de colores
Plug 'github/copilot.vim'                        " Autocompletado con GitHub Copilot
Plug 'nvim-treesitter/nvim-treesitter'           " Resaltado avanzado
Plug 'neovim/nvim-lspconfig'                     " Configuración de LSP
Plug 'williamboman/mason.nvim'                   " Gestión de servidores LSP
Plug 'williamboman/mason-lspconfig.nvim'         " Integración Mason con LSPConfig
Plug 'nvimdev/lspsaga.nvim'                      " Interfaz mejorada para LSP
Plug 'lukas-reineke/indent-blankline.nvim'       " Muestra guías de indentación
Plug 'nvim-lualine/lualine.nvim'                 " Muestra una barra de estado
Plug 'nvim-telescope/telescope.nvim'             " Búsqueda avanzada
Plug 'nvim-lua/plenary.nvim'                     " Dependencia para Telescope
Plug 'nvim-neotest/neotest'                      " Core de Neotest
Plug 'nvim-neotest/neotest-vim-test'             " Adaptador para vim-test
Plug 'vim-test/vim-test'                         " Plugin base para correr tests
Plug 'nvim-lua/plenary.nvim'                     " Dependencia requerida
Plug 'nvim-neotest/nvim-nio'                     " Dependencia requerida
Plug 'rmagatti/auto-session'                     " Gestión de sesiones
Plug 'tpope/vim-fugitive'                        " Herramientas de Git
Plug 'matze/vim-move'                            " Mover líneas y bloques de texto
Plug 'mg979/vim-visual-multi'                    " Múltiples cursores

call plug#end()


" ==============================
"    Configuraciones por Lua
" ==============================
let mapleader = " "

" Vim
lua require("config.diagnostic")
lua require("config.sessionoptions")

" Plugins
lua require("config.nvimtree")
lua require("config.treesitter")
lua require("config.mason-lsp")
lua require("config.indent-blankline")
lua require("config.lualine")
lua require("config.telescope")
lua require("config.neotest")
lua require("config.auto-session")
lua require("config.vim-visual-multi")


" ==============================
"     Comandos personalizados
" ==============================
lua require("commands.pdf-utils")
lua require("commands.toggle-terminal")


" ==============================
"     Configuración general
" ==============================
set number                                       " Mostrar números de línea
set relativenumber                               " Números relativos para moverte rápido
set encoding=utf-8                               " Habilitar UTF-8 para codificación de texto
set fileencoding=utf-8                           " Codificación de archivos en UTF-8
set tabstop=4                                    " Ancho de tabulador en espacios
set shiftwidth=4                                 " Ancho de sangría automática en espacios
set expandtab                                    " Convertir tabs en espacios al insertar
set cursorline                                   " Resaltar la línea actual del cursor
set clipboard=unnamedplus                        " Usar el portapapeles del sistema operativo
set termguicolors                                " Habilitar soporte para colores verdaderos
set splitright                                   " Abrir divisiones verticales nuevas a la derecha
set splitbelow                                   " Abrir divisiones horizontales nuevas abajo
set noequalalways                                " Mantener tamaños de ventanas al abrir o cerrar nuevas
set shell=C:/PROGRA~1/Git/bin/bash.exe           " Configurar Git Bash como shell predeterminado
set shellcmdflag=-c                              " Flag para ejecutar comandos en el shell configurado
set shellquote=                                  " No usar comillas adicionales al invocar comandos
set shellxquote=                                 " No usar comillas externas al invocar comandos
set list                                         " Mostrar caracteres no imprimibles
set listchars=tab:→\ ,trail:·                    " Configurar visualización de tabulaciones y espacios finales

autocmd WinEnter * setlocal winfixheight         " Fijar altura de la ventana actual para evitar redimensionamiento
autocmd WinEnter * setlocal winfixwidth          " Fijar ancho de la ventana actual para evitar redimensionamiento

syntax on                                        " Habilitar resaltado de sintaxis
filetype plugin indent on                        " Habilitar detección automática de tipo de archivo


" ==============================
"     Esquema de colores
" ==============================
set background=dark                              " Configurar esquema de colores oscuro
colorscheme vscode                               " Definir esquema de colores
set colorcolumn=120                              " Setea una línea vertical en la columna 120
:highlight ColorColumn guibg=#404040             " Resaltar la columna de los 120 caracteres


" ==============================
"     Atajos/Remapeos
" ==============================
nnoremap <C-n> :NvimTreeToggle<CR>                                              " Abrir/cerrar nvim-tree (Ctrl + b)
nnoremap <Char-241> :ToggleTerminal<CR>                                         " Abrir consola inferior (Ctrl + ñ)
nnoremap <leader>tt :lua require("neotest").run.run()<CR>                       " Correr el test actual
nnoremap <leader>tf :lua require("neotest").run.run(vim.fn.expand("%"))<CR>     " Correr todos los tests del archivo
nnoremap <leader>gd :Gdiffsplit<CR>                                             " Ver git diff en ventana
nnoremap <leader>r :Lspsaga rename<CR>                                          " Renombrar símbolo
nnoremap <leader>ca :Lspsaga code_action<CR>                                    " Acciones de código

" Buscar archivos (Ctrl + t)
nnoremap <C-t> :Telescope find_files<CR>

" Buscar texto en el proyecto (Ctrl + f)
nnoremap <C-f> :Telescope live_grep<CR>

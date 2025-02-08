# Configuración de Neovim

Este repositorio contiene mi configuración de Neovim. A continuación se describen los elementos principales.

## Requisitos previos

- **Administrador de plugins**: [lazy.nvim](https://github.com/folke/lazy.nvim).

## Estructura

- `init.lua`: Archivo principal de configuración que carga los módulos.
- `lua/`: Contiene configuraciones modulares divididas por funcionalidad y plugins.
  - `commands/`: Contiene scripts que definen comandos personalizados.
  - `config/`: Incluye configuraciones generales y ajustes para plugins.
  - `plugins/`: Subdirectorio dedicado a los plugins. Cada archivo contiene configuración para un plugin específico.

```plaintext
nvim/
├── init.lua
├── lua/
    ├── commands/
    │   ├── un-command.lua
    │   ├── otro-command.lua
    ├── config/
    │   ├── autocmds.lua
    │   ├── keymaps.lua
    │   ├── lazy.lua
    │   ├── options.lua
    ├── plugins/
        ├── nombre-de-un-plugin/
        │   ├── init.lua
        │   ├── algo-de-este-plugin.lua
        ├── nombre-de-otro-plugin.lua
```

## Plugins

Listado, en orden alfabético, de los plugins con configuraciones adicionales a las de LazyVim y de los instalados por
fuera de LazyVim, una descripción breve y el archivo de configuración correspondiente.

- **LazyVim**:
  - Configuración base para Neovim.
  - `lazyvim.lua`.
- **mason-lspconfig.nvim**:
  - Gestor de servidores LSP.
  - `mason-lspconfig-nvim.lua`.
- **neo-tree.nvim**:
  - Explorador de archivos.
  - `neo-tree-nvim.lua`.
- **snacks.nvim**:
  - Configuración de terminal.
  - `snacks-nvim.lua`.
- **vim-visual-multi**:
  - Edición simultánea en múltiples posiciones. No viene con LazyVim.
  - `vim-visual-multi.lua`.
- **lualine.nvim**:
  - Barra de estado personalizable.
  - `lualine-nvim/init.lua`.
- **nvim-lspconfig**:
  - Configuración de servidores LSP.
  - `nvim-lspconfig/init.lua`.

## Commands

### PDF Utils

- `:CompilarPdf`: Compila a PDF el documento LaTeX actual.
- `:VerPdf`: Abre el PDF del documento actual en una ventana de Brave en incógnito.

## Opciones

- `autocmds.lua`: Configuración de autocmds.
- `keymaps.lua`: Configuración de atajos de teclado.
- `lazy.lua`: Configuración del gestor de plugins Lazy.nvim.
- `options.lua`: Configuración general de Neovim.


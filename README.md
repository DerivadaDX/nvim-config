# Configuración de Neovim

Este repositorio contiene mi configuración de Neovim. A continuación se describen los elementos principales.

## Requisitos previos

- **Administrador de plugins**: [vim-plug](https://github.com/junegunn/vim-plug).
- **Dependencias adicionales**: Algunos plugins requieren herramientas externas. Consultar las secciones de plugins.

## Estructura

- `init.lua`: Archivo principal de configuración que carga los módulos.
- `lua/`: Contiene configuraciones modulares divididas por funcionalidad y plugins.
  - `commands/`: Contiene scripts que definen comandos personalizados.
  - `config/`: Incluye configuraciones generales y ajustes para plugins.
    - `config/plugins/`: Subdirectorio dedicado a los plugins. Cada archivo contiene configuración para un plugin
      específico y sus atajos de teclado. Algunos plugins podrían llevar varios archivos de configuración y en ese caso
      se agrupan en un subdirectorio con el nombre del plugin.
    - `diagnostic.lua`: Configuración de diagnósticos.
    - `tabs-and-indentations.lua`: Configuración de tabulaciones y sangrías.

```plaintext
nvim/
├── init.lua
├── lua/
    ├── commands/
    │   ├── un-command.lua
    │   ├── otro-command.lua
    ├── config/
        ├── una-cosa-de-nvim.lua
        ├── otra-cosa-de-nvim.lua
        ├── plugins/
            ├── un-plugin/
            │   ├── init.lua
            │   ├── algo-de-este-plugin.lua
            ├── de-un-plugin.lua
            ├── de-otro-plugin.lua
```

## Plugins

Listado de los plugins principales ordenados alfabéticamente, una descripción breve y el archivo de configuración
correspondiente.

- **AutoSession**:
  - Guarda y restaura sesiones automáticamente.
  - `auto-session.lua`.
- **Diagnostics Loclist Plus for Neovim**:
  - Muestra los diagnósticos en la lista de localizaciones.
  - `diagnostics-loclist-plus.lua`.
- **GitHub Copilot for Vim and Neovim**:
  - Integración con GitHub Copilot.
  - `copilot.lua`.
- **gitsigns.nvim**:
  - Muestra los cambios en el código.
  - `gitsigns.lua`.
- **Indent-Blankline**:
  - Plugin para visualizar indentación.
  - `indent-blankline.lua`.
- **lualine.nvim**:
  - Barra de estado personalizable.
  - `lualine.lua`.
- **Neo-tree.nvim**:
  - Explorador de archivos.
  - `neo-tree.lua`.
- **nvim-cmp**:
  - Autocompletado.
  - `nvim-cmp.lua`.
- **nvim-lspconfig**:
  - Gestor de servidores LSP para instalación y gestión sencilla.
  - `lspconfig.lua`.
- **nvim-treesitter**:
  - Resaltado avanzado basado en árboles sintácticos.
  - `treesitter.lua`.
- **nvim-ufo**:
  - Mejora la funcionalidad de plegado de código.
  - `nvim-ufo.lua`.
- **statuscol.nvim**:
  - Permite personalizar la columna de estado.
  - `statuscol.lua`.
- **telescope.nvim**:
  - Herramienta de búsqueda potente.
  - `telescope.lua`.
- **vim-floaterm**:
  - Terminal flotante.
  - `vim-floaterm.lua`.
- **vim-visual-multi**:
  - Edición simultánea en múltiples posiciones.
  - `vim-visual-multi.lua`.

## Commands

### PDF Utils

- `:CompilarPdf`: Compila a PDF el documento LaTeX actual.
- `:VerPdf`: Abre el PDF del documento actual en una ventana de Brave en incógnito.


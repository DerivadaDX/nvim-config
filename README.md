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
      específico y sus atajos de teclado.
    - `diagnostic.lua`: Configuración de diagnósticos.
    - `tabs-and-indentations.lua`: Configuración de tabulaciones y sangrías.
  - `plugins/`: Contiene plugins creados por mí.

```plaintext
nvim/
├── init.lua
├── lua/
    ├── commands/
    │   ├── un-command.lua
    │   ├── otro-command.lua
    ├── config/
    │   ├── una-cosa-de-nvim.lua
    │   ├── otra-cosa-de-nvim.lua
    │   ├── plugins/
    │       ├── de-un-plugin.lua
    │       ├── de-otro-plugin.lua
    ├── plugins/
    │   ├── un-plugin.lua
    │   ├── otro-plugin.lua
```

## Plugins

- **Fugitive**: Integración con Git. Archivo de configuración `fugitive.lua`.
- **Indent-Blankline**: Plugin para visualizar indentación. Archivo de configuración `indent-blankline.lua`.
- **Lualine**: Barra de estado personalizable. Archivo de configuración `lualine.lua`.
- **LSP Config**: Gestor de servidores LSP para instalación y gestión sencilla. Archivo de configuración `lspconfig.lua`.
- **Nvim-Tree**: Explorador de archivos. Archivo de configuración `nvimtree.lua`.
- **Telescope**: Herramienta de búsqueda potente. Archivo de configuración `telescope.lua`.
- **Treesitter**: Resaltado avanzado basado en árboles sintácticos. Archivo de configuración `treesitter.lua`.
- **Vim-Visual-Multi**: Edición simultánea en múltiples posiciones. Archivo de configuración `vim-visual-multi.lua`.

### Plugins míos

- **Diagnostics Loclist**: Muestra los diagnósticos en la lista de localizaciones.
  Archivo de configuración `diagnostics-loclist.lua`.

## Commands

### PDF Utils

- `:CompilarPdf`: Compila a PDF el documento LaTeX actual.
- `:VerPdf`: Abre el PDF del documento actual en una ventana de Brave en incógnito.

### Toggle Terminal

- `:ToggleTerminal`: Cierra todas las terminales abiertas. Si no hay terminales abiertas, abre una de Git Bash en la
  parte inferior de la ventana.


# Configuración de Neovim

Este repositorio contiene mi configuración de Neovim. A continuación se describen los elementos principales.

## Requisitos previos

- **Administrador de plugins**: [lazy.nvim](https://github.com/folke/lazy.nvim).
- CLI de tree-sitter: `npm install -g tree-sitter-cli`.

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

## Commands

### PDF Utils

- `:CompilarPdf`: Compila a PDF el documento LaTeX actual.
- `:VerPdf`: Abre el PDF del documento actual en una ventana de Brave en incógnito.

## Opciones

- `autocmds.lua`: Configuración de autocmds.
- `keymaps.lua`: Configuración de atajos de teclado.
- `lazy.lua`: Configuración del gestor de plugins Lazy.nvim.
- `options.lua`: Configuración general de Neovim.


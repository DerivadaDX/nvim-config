<h1 align="center">Configuración de Neovim</h1>

<p align="center">
  <a href="https://github.com/DerivadaDX/nvim-config/tags">
    <img src="https://img.shields.io/github/v/tag/DerivadaDX/nvim-config?label=version" alt="Versión de la configuración">
  </a>
  <a href="LICENSE">
    <img src="https://img.shields.io/badge/license-MIT-green" alt="Licencia MIT">
  </a>
</p>

Mi configuración personal de Neovim, basada en LazyVim y escrita en Lua, adaptada a mi flujo de trabajo.

<p align="center">
  <img src="docs/nvim-config.webp" alt="Neovim con el explorador Neo-tree, código Lua y la barra de estado de Lualine">
</p>

## Requisitos previos

- [Neovim](https://neovim.io/) 0.12.0 o superior.
- [Git](https://git-scm.com/) y [LazyGit](https://github.com/jesseduffield/lazygit).
- [Tree-sitter CLI](https://github.com/tree-sitter/tree-sitter) 0.26.1 o superior.
- Un compilador de C, `tar` y `curl` disponibles en el `PATH`.
- Una [Nerd Font](https://www.nerdfonts.com/) para visualizar los íconos.
- **Windows:** PowerShell 7 para la terminal integrada.
- **Go (Linux):** Go SDK.
- **C# (Linux):** .NET SDK y EasyDotnet (`dotnet tool install -g EasyDotnet`), con `~/.dotnet/tools` en el `PATH`.
  El servidor Roslyn (`roslyn-language-server`) lo instala `easy-dotnet.nvim` automáticamente.
- **LaTeX:** `latexmk` para compilar archivos PDF.

El administrador de plugins [lazy.nvim](https://github.com/folke/lazy.nvim) se instala automáticamente al iniciar Neovim por primera vez.

## Instalación local

Este repo incluye un instalador para recrear la ruta esperada por Neovim:

```bash
./install.sh
```

El script:

- crea `~/.config` si hace falta
- si `~/.config/nvim` ya apunta a este repo, no hace cambios
- si `~/.config/nvim` existe como archivo o directorio real, lo renombra a `~/.config/nvim.bkp`
- si `~/.config/nvim.bkp` ya existe, aborta para no pisar backups previos
- crea el symlink `~/.config/nvim -> <repo>`

Si `~/.config/nvim` ya es un symlink a otro destino, también aborta para evitar reemplazar una configuración ajena por
error.

### Restaurar la configuración anterior

Si el instalador generó un respaldo en `~/.config/nvim.bkp`, se puede restaurar la configuración anterior cerrando Neovim y ejecutando los siguientes comandos.

Antes de continuar, comprobar que `~/.config/nvim` sea un enlace simbólico a este repositorio y que exista el respaldo:

```bash
ls -ld ~/.config/nvim ~/.config/nvim.bkp
```

Eliminar el enlace simbólico y restaurar el respaldo:

```bash
unlink ~/.config/nvim
mv ~/.config/nvim.bkp ~/.config/nvim
```

Este procedimiento no elimina el repositorio ni los datos de los plugins instalados.

## Atajos de teclado

La tecla `<leader>` corresponde a la barra espaciadora. Se conservan la mayoría de los [atajos predeterminados de LazyVim](https://www.lazyvim.org/keymaps).

| Atajo | Acción |
| --- | --- |
| `Ctrl+D` | Iniciar el reemplazo interactivo de la palabra actual o del texto seleccionado. Se busca imitar `Ctrl+D` de VS Code, pero sin crear múltiples cursores. |
| `<leader>N` | Mostrar los comandos de .NET (Linux). |
| `<leader>db` | **Debug:** agregar o quitar un breakpoint. |
| `<leader>dc` | **Debug:** ejecutar hasta el cursor. |
| `<leader>dd` | **Debug:** avanzar sin entrar en la función. |
| `<leader>dD` | **Debug:** iniciar o continuar la ejecución. |

## Estructura

- `init.lua`: Archivo principal de configuración que carga los módulos.
- `lua/`: Contiene configuraciones modulares divididas por funcionalidad y plugins.
  - `commands/`: Contiene scripts que definen comandos personalizados.
  - `config/`: Incluye configuraciones generales y ajustes para plugins.
  - `plugins/`: Subdirectorio dedicado a los plugins. Cada archivo contiene configuración para un plugin específico.

```plaintext
.
├── init.lua
└── lua/
    ├── commands/
    │   ├── un-command.lua
    │   ├── otro-command.lua
    ├── config/
    │   ├── autocmds.lua
    │   ├── keymaps.lua
    │   ├── lazy.lua
    │   ├── options.lua
    └── plugins/
        ├── nombre-de-un-plugin/
        │   ├── init.lua
        │   ├── algo-de-este-plugin.lua
        ├── nombre-de-otro-plugin.lua
```

## Commands

### PDF Utils

- `:CompilarPdf`: Compila a PDF el documento LaTeX actual.
- `:VerPdf`: Abre el PDF del documento actual en la aplicación por defecto del SO.

## Opciones

- `autocmds.lua`: Configuración de autocmds.
- `keymaps.lua`: Configuración de atajos de teclado.
- `lazy.lua`: Configuración del gestor de plugins Lazy.nvim.
- `options.lua`: Configuración general de Neovim.

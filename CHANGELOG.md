# Changelog

All notable changes to this project will be documented in this file. See [commit-and-tag-version](https://github.com/absolute-version/commit-and-tag-version) for commit guidelines.

## [4.0.0](https://github.com/DerivadaDX/nvim-config/compare/v3.0.0...v4.0.0) (2026-12-15)

### ⚠ BREAKING CHANGES

* **commands:** eliminación de los alias de :wa

### Features

* **commands:** eliminación de los alias de :wa ([b584423](https://github.com/DerivadaDX/nvim-config/commit/b584423406435fdd337023928e18d86c7d471285))
## [3.0.0](https://github.com/DerivadaDX/nvim-config/compare/v2.4.0...v3.0.0) (2026-12-10)

### ⚠ BREAKING CHANGES

* **lsp:** deshabilitación de herramientas de go en windows
* **csharp:** reemplazo de omnisharp por easy-dotnet con roslyn en linux
* **terminal:** uso de powershell 7 en las terminales de windows

### Features

* **csharp:** reemplazo de omnisharp por easy-dotnet con roslyn en linux ([fbdbf36](https://github.com/DerivadaDX/nvim-config/commit/fbdbf3637ea6a44ceb15f97da070e0393546a082))
* **lsp:** deshabilitación de herramientas de go en windows ([b8076fa](https://github.com/DerivadaDX/nvim-config/commit/b8076fa623a508e1a5ca4d3b40e2db66a4fa8e79))
* **options:** activación predeterminada de la corrección ortográfica ([f656c40](https://github.com/DerivadaDX/nvim-config/commit/f656c406ec86034faa93a8a464b0cb6e69164661))
* **terminal:** uso de powershell 7 en las terminales de windows ([5cfa4c3](https://github.com/DerivadaDX/nvim-config/commit/5cfa4c37c9a15f046f3a1e8ecc32bd3c1fc28bd4))

### Bug Fixes

* **compiler:** seleccionar gcc para tree-sitter en windows ([6980228](https://github.com/DerivadaDX/nvim-config/commit/6980228330db112c1922bf7d04b04f3b7c457e55))
* **spell:** usar el diccionario de la unidad z en windows ([4d1ab9a](https://github.com/DerivadaDX/nvim-config/commit/4d1ab9a29d1e08fb9f291d4fa89009e1a5ad2109))
* **terminal:** resolución de powershell y normalización de directorios en windows ([562cdd4](https://github.com/DerivadaDX/nvim-config/commit/562cdd4fe9c54685057ef0424910f396b9e5e8b4))
## [2.4.0](https://github.com/DerivadaDX/nvim-config/compare/v2.3.0...v2.4.0) (2026-07-20)


### Features

* **plugins:** deshabilitación de extra ai.copilot y desinstalación de copilot.lua ([83f1dfd](https://github.com/DerivadaDX/nvim-config/commit/83f1dfdb4c724069c987d8606392cfdb2dd5c9d1))

## [2.3.0](https://github.com/DerivadaDX/nvim-config/compare/v2.2.0...v2.3.0) (2026-05-23)


### Features

* **pdf-utils:** mejora de logs en compilación ([17c5aec](https://github.com/DerivadaDX/nvim-config/commit/17c5aec4bc39685d6c0a9144f653970c098a0c98))
* **pdf-utils:** uso de app default para pdfs en VerPdf ([62ea9f7](https://github.com/DerivadaDX/nvim-config/commit/62ea9f7f4b4d758bf91824bd4d4ac9e3d50f19a5))

## [2.2.0](https://github.com/DerivadaDX/nvim-config/compare/v2.1.0...v2.2.0) (2026-05-07)


### Features

* **autocmds:** se amplió autocmd de build para archivos dotnet ([1f2ae70](https://github.com/DerivadaDX/nvim-config/commit/1f2ae701963720c9ce68d2d7f10affc90bd927bd))
* **conform:** se agregó uso de prettier para javascript y typescript ([57b3d75](https://github.com/DerivadaDX/nvim-config/commit/57b3d75d71690307b69deeeb1b0d5266b99de792))
* **conform:** se configura sangría de shfmt ([42d3902](https://github.com/DerivadaDX/nvim-config/commit/42d39027b839e00616a1bbf6e738fe251ebe5505))
* **lualine:** se agregó indicador de grabado de macro ([c72dfa9](https://github.com/DerivadaDX/nvim-config/commit/c72dfa97e77a0f730935b1ceb4e7f8d6b2174356))
* **options:** se deshabilita autoformateo ([cc54d79](https://github.com/DerivadaDX/nvim-config/commit/cc54d7961f8d26a3efb40ce146741564f0d11837))
* **setup:** se agregó script de instalación local ([e888571](https://github.com/DerivadaDX/nvim-config/commit/e888571127db3560bc4818251084580c63636c6c))

## [2.1.0](https://github.com/DerivadaDX/nvim-config/compare/v2.0.0...v2.1.0) (2026-03-13)


### Features

* **autocmds:** agregado de keymap para compilar proyectos .NET ([48a62c4](https://github.com/DerivadaDX/nvim-config/commit/48a62c46e1bb33f6143fae4b80efa3d131e8b1f7))
* **commands:** creación de comandos :Wa y :WA ([9c580a5](https://github.com/DerivadaDX/nvim-config/commit/9c580a5ac383994d4bd4e2c5feeeb8da82d6927e))
* **config:** cambio de números de línea a modo absoluto ([#19](https://github.com/DerivadaDX/nvim-config/issues/19)) ([d0a5e1e](https://github.com/DerivadaDX/nvim-config/commit/d0a5e1edc7388ad3c9ab368d31b67b4c5597791f))
* **config:** cambio directorio de diccionario spellcheck ([52a16bd](https://github.com/DerivadaDX/nvim-config/commit/52a16bd3f63bb8a88d4505502381341cc10f4514))
* **conform:** seteo de latexindent como formatter de archivos .tex ([#22](https://github.com/DerivadaDX/nvim-config/issues/22)) ([ac1f6ae](https://github.com/DerivadaDX/nvim-config/commit/ac1f6aef7ccda0456f881a477d90af0fa2904fbd))
* **copilot-chat-nvim:** configuración de Claude 3.5 como modelo por defecto ([#10](https://github.com/DerivadaDX/nvim-config/issues/10)) ([ae1798a](https://github.com/DerivadaDX/nvim-config/commit/ae1798a5aa5b6e77d2e81e96182ee9d9617626ad))
* **keymaps:** configuración de mapping <C-d> en modo visual ([#14](https://github.com/DerivadaDX/nvim-config/issues/14)) ([0a8a181](https://github.com/DerivadaDX/nvim-config/commit/0a8a181b02b60bce5c9e88ae3c04162b12f91a46))
* **lsp:** configuración de golang ([#9](https://github.com/DerivadaDX/nvim-config/issues/9)) ([8fb4a4b](https://github.com/DerivadaDX/nvim-config/commit/8fb4a4b224420e7bea73ec4da1fcadf6bb8a7333))
* **lsp:** configuración de gopls para no mostrar placeholders ([#11](https://github.com/DerivadaDX/nvim-config/issues/11)) ([d1fe7cf](https://github.com/DerivadaDX/nvim-config/commit/d1fe7cf3471a6248abf2c1aa6936476035720ae3))
* **pdf-utils:** adaptación para que los comandos funcionen en linux y windows ([#21](https://github.com/DerivadaDX/nvim-config/issues/21)) ([feb9c4e](https://github.com/DerivadaDX/nvim-config/commit/feb9c4e6cd9ae44dff4e3d7b1be84e841e7a2531))
* **plugins:** configuración de goimports como formateador por defecto de archivos go ([#13](https://github.com/DerivadaDX/nvim-config/issues/13)) ([ec6abe8](https://github.com/DerivadaDX/nvim-config/commit/ec6abe82e43ab7f8600bbdc4e7717cd9f6e8ecf6))
* **plugins:** configuración de herramientas de debug para Go ([#17](https://github.com/DerivadaDX/nvim-config/issues/17)) ([2cdb1c3](https://github.com/DerivadaDX/nvim-config/commit/2cdb1c3d82fa6b062fb184f3420e52f5426ce329))
* **plugins:** configuración de herramientas de tests para Go ([#16](https://github.com/DerivadaDX/nvim-config/issues/16)) ([8b6e273](https://github.com/DerivadaDX/nvim-config/commit/8b6e273ecbc83a89d78b4c1fb6e2ad11311cf1c0))
* **plugins:** habilitación de extras para programar con c ([0fbd732](https://github.com/DerivadaDX/nvim-config/commit/0fbd732c818fce91403e7c0859c837bf8c48e791))
* **plugins:** habilitación extras para programar en c# ([5e3d299](https://github.com/DerivadaDX/nvim-config/commit/5e3d29961a796f78682c0e9d2af0c3f1db5d29eb))
* **plugins:** keymaps para aceptar parcialmente las sugerencias de copilot ([38b5729](https://github.com/DerivadaDX/nvim-config/commit/38b572952b454a8b354050453d5c73beedd0ec04))
* **plugins:** se eliminó configuración de copilot chat ([e873b5d](https://github.com/DerivadaDX/nvim-config/commit/e873b5dced1448bbbd1ae91f74649c6bb5501149))
* **snacks:** configuración de terminal para linux ([#20](https://github.com/DerivadaDX/nvim-config/issues/20)) ([dee98f2](https://github.com/DerivadaDX/nvim-config/commit/dee98f2dc28255a8946f7c95ca3e926096444d76))


### Bug Fixes

* **lang/csharp:** se configura correctamente csharpier para que funcione ([914a037](https://github.com/DerivadaDX/nvim-config/commit/914a0373d17e3fa3f3ce91ec4dca1f4319394bf4))
* **lualine:** cambio de orden entre branch y sync_status ([f67333d](https://github.com/DerivadaDX/nvim-config/commit/f67333d8f23ae959945778d5ed6e1488f85452ea))
* **neotest:** corrección de carga dinámica de adapater en función del tipo de proyecto ([f5d36fc](https://github.com/DerivadaDX/nvim-config/commit/f5d36fcd065bf130a6705a92fc24c4efff1cbc90))
* **nvim-lspconfig:** corrección de error al cargar la config de los lsp desde sus archivos ([#12](https://github.com/DerivadaDX/nvim-config/issues/12)) ([21b831b](https://github.com/DerivadaDX/nvim-config/commit/21b831b2ad4d9679823ade8ed29fca20fec360f6))

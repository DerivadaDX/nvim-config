require("mason").setup()

local lspconfig = require("lspconfig").ts_ls.setup({
    cmd = { "typescript-language-server", "--stdio" },
    flags = {
        debounce_text_changes = 150,
    },
})

require("lspsaga").setup({
	lightbulb = {
		enable = false,
	}
})

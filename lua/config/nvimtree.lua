require("nvim-tree").setup({
    renderer = {
        icons = {
            show = {
                file = true,
                folder = true,
                folder_arrow = true,
                git = true,
            },
        },
    },
    view = { width = 35 },
    filters = { dotfiles = false },
})

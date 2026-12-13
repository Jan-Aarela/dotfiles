return {
    {
        "petertriho/nvim-scrollbar",
        lazy = false,
        enabled = false,

        opts = {
            scrollbar = {
                enabled = false,
                preset = "zed", -- e.g. vscode, zed, intellij, minimal, review, search, navigate
                autohide = false,
                floats = {
                    snacks = true, -- pairs well with LazyVim's snacks.nvim picker
                },
            },
            providers = {
                search = { incsearch = true },
                marks = { numbers = true },
                -- gitsigns is already included in LazyVim by default
                gitsigns = true,
            },
            -- Optional minimap (off by default):
            minimap = {
                enabled = true,
                max_lines = false,
                window = {
                    border = "none",
                    wo = {},
                },
                viewport = false,
            },
        },
    },
}

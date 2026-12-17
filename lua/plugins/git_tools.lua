return {
    { "tpope/vim-fugitive"},
    -- Enables :GBrowse -- See: https://github.com/tpope/vim-fugitive/issues/2309
    {"tpope/vim-rhubarb"},
    -- Nav shortcuts --
    {"tpope/vim-unimpaired"},
    {
        "lewis6991/gitsigns.nvim",
        config = function()
            require("gitsigns").setup()
        end
    },
    -- Trying Neogit next to fugitive (keymaps in after/plugin/git_tools.lua)
    {
        "NeogitOrg/neogit",
        cmd = "Neogit", -- lazy-load so Diffview isn't pulled in at startup
        dependencies = {
            "nvim-lua/plenary.nvim",
            "dlyongemallo/diffview.nvim", -- maintained fork of sindrets/diffview.nvim
            "ibhagwan/fzf-lua",
        },
        opts = {},
    },
    {
        "dlyongemallo/diffview.nvim",
        cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory" },
    },
}


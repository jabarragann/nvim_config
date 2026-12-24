return {
    {
        "tpope/vim-fugitive",
        init = function()
            -- Bypass fugitive's broken netrw#BrowseX fallback (E118), see
            -- https://github.com/tpope/vim-fugitive/issues/2441
            vim.api.nvim_create_user_command("Browse", function(o)
                vim.ui.open(o.args)
            end, { nargs = 1, desc = "Open URL in browser" })
        end,
    },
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


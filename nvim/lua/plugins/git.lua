return {
    {
        "lewis6991/gitsigns.nvim",
        event = { "BufReadPost", "BufWritePost", "BufNewFile" },

        opts = {
            signcolumn = true,
            current_line_blame = true,
        },
    },
    {
        "NeogitOrg/neogit",
        cmd = "Neogit",

        dependencies = {
            "nvim-lua/plenary.nvim",
            "sindrets/diffview.nvim",
            "folke/snacks.nvim",
        },

        keys = {
            { "<leader>gg", "<cmd>Neogit<cr>", desc = "Show Neogit UI" },
        },

        opts = {
            kind = "floating",

            floating = {
                border = { "", " ", "", "", "", " ", "", "" },
            },
        },
    },
}

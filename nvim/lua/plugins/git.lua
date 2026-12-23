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

            commit_editor = {
                kind = "floating",
                show_staged_diff = false,
            },

            commit_view = { kind = "floating" },
            commit_select_view = { kind = "floating" },
            stash_list_view = { kind = "floating" },
            rebase_editor = { kind = "floating" },
            merge_editor = { kind = "floating" },
            log_view = { kind = "floating" },
            refs_view = { kind = "floating" },
            preview_buffer = { kind = "floating" },

            floating = {
                border = "solid",
                width = 0.9,
                height = 0.85,
            },
        },
    },
}

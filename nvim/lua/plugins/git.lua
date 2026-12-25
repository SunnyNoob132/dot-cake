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
            "folke/snacks.nvim",

            {
                "esmuellert/codediff.nvim",
                cmd = "CodeDiff",

                opts = {
                    keymaps = {
                        conflict = {
                            accept_incoming = "ct",
                            accept_current = "co",
                            accept_both = "cb",
                            discard = "cx",
                            accept_all_incoming = "cT",
                            accept_all_current = "cO",
                            accept_all_both = "cB",
                            discard_all = "cX",
                            next_conflict = "]x",
                            prev_conflict = "[x",
                            diffget_incoming = "2do",
                            diffget_current = "3do",
                        },
                    },
                },
            },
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

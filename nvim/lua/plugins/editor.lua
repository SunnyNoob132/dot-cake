return {
    {
        "nvim-lualine/lualine.nvim",
        event = { "BufReadPost", "BufWritePost", "BufNewFile" },

        dependencies = {
            "nvim-mini/mini.icons",
            "AndreM222/copilot-lualine",
        },

        opts = {
            options = {
                component_separators = "",
                section_separators = { left = "", right = "" },
            },

            sections = {
                lualine_a = { { "mode", separator = { left = "" }, right_padding = 2 } },

                lualine_b = {
                    "filename",
                    "branch",
                    {
                        "copilot",
                        show_colors = true,

                        symbols = {
                            spinners = "dots_negative",
                        },
                    },
                },

                lualine_c = {
                    {
                        "diagnostics",
                        symbols = { error = " ", warn = " ", info = " ", hint = "󰌵 " },
                    },
                },

                lualine_x = { "lsp_status" },
                lualine_y = { "filetype", "progress" },

                lualine_z = {
                    { "location", separator = { right = "" }, left_padding = 2 },
                },
            },

            inactive_sections = {
                lualine_a = { "filename" },
                lualine_b = {},
                lualine_c = {},
                lualine_x = {},
                lualine_y = {},
                lualine_z = { "location" },
            },

            tabline = {},
            extensions = {},
        },
    },
    {
        "lukas-reineke/indent-blankline.nvim",
        main = "ibl",
        event = { "BufReadPost", "BufWritePost", "BufNewFile" },

        opts = {},
    },
    {
        "Bekaboo/dropbar.nvim",
        event = { "BufReadPost", "BufWritePost", "BufNewFile" },

        keys = {
            {
                "<Leader>;",
                desc = "Pick symbols in winbar",

                function()
                    require("dropbar.api").pick()
                end,
            },
            {
                "[;",
                desc = "Go to start of current context",

                function()
                    require("dropbar.api").goto_context_start()
                end,
            },
            {
                "];",
                desc = "Select next context",

                function()
                    require("dropbar.api").select_next_context()
                end,
            },
        },
    },
    {
        "nvzone/menu",
        dependencies = { "nvzone/volt" },

        keys = {
            {
                "<RightMouse>",
                mode = { "n", "v", "i" },
                desc = "Open context menu",

                function()
                    require("menu.utils").delete_old_menus()

                    vim.cmd.exec('"normal! \\<RightMouse>"')

                    local buf = vim.api.nvim_win_get_buf(vim.fn.getmousepos().winid)
                    local options = "default"

                    require("menu").open(options, { mouse = true })
                end,
            },
        },
    },
}

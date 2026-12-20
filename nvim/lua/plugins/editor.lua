return {
    {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",
        lazy = false,

        dependencies = {
            "nvim-lua/plenary.nvim",
            "MunifTanjim/nui.nvim",
            "nvim-tree/nvim-web-devicons",
        },

        opts = {
            close_if_last_window = true,

            filesystem = {
                bind_to_cwd = true,
                use_libuv_file_watcher = true,

                filtered_items = { hide_dotfiles = false },

                follow_current_file = {
                    enabled = true,
                    leave_dirs_open = true,
                },

                commands = {
                    trash = function(state)
                        local inputs = require("neo-tree.ui.inputs")
                        local utils = require("neo-tree.utils")
                        local node = state.tree:get_node()

                        if not node then
                            return
                        end

                        local path = node.path
                        local _, name = utils.split_path(path)

                        inputs.confirm(("Are you sure you want to trash '%s'?"):format(name), function(confirmed)
                            if not confirmed then
                                return
                            end

                            pcall(function()
                                vim.fn.system({ "trash", vim.fn.fnameescape(path) })

                                if vim.v.shell_error ~= 0 then
                                    vim.notify("trash command failed...", vim.log.levels.ERROR, { title = "Neo-tree" })
                                end
                            end)

                            require("neo-tree.sources.manager").refresh(state.name)
                        end)
                    end,

                    trash_visual = function(state, selected_nodes)
                        local inputs = require("neo-tree.ui.inputs")

                        inputs.confirm(
                            "Are you sure you want to trash " .. #selected_nodes .. " files?",
                            function(confirmed)
                                if not confirmed then
                                    return
                                end

                                for _, node in ipairs(selected_nodes) do
                                    pcall(function()
                                        vim.fn.system({ "trash", node:get_id() })

                                        if vim.v.shell_error ~= 0 then
                                            vim.notify(
                                                "trash command failed...",
                                                vim.log.levels.ERROR,
                                                { title = "Neo-tree" }
                                            )
                                        end
                                    end)
                                end

                                require("neo-tree.sources.manager").refresh(state.name)
                            end
                        )
                    end,
                },

                -- 2) Remap "d" to trash (and "D" for visual multi-trash)
                window = {
                    mappings = {
                        ["d"] = "trash",
                        ["D"] = "trash_visual",
                        ["x"] = "delete",
                    },
                },
            },
        },
    },
    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        event = { "BufReadPost", "BufWritePost", "BufNewFile" },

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
            extensions = { "neo-tree" },
        },
    },
    {
        "akinsho/bufferline.nvim",
        version = "*",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        event = { "BufReadPost", "BufWritePost", "BufNewFile" },

        keys = {
            { "<D-l>", "<cmd>BufferLineCycleNext<cr>", desc = "Next Buffer" },
            { "<D-j>", "<cmd>BufferLineCyclePrev<cr>", desc = "Prev Buffer" },
            { "<D-S-l>", "<cmd>BufferLineMoveNext<cr>", desc = "Move Buffer Right" },
            { "<D-S-j>", "<cmd>BufferLineMovePrev<cr>", desc = "Move Buffer Left" },
            { "<leader>bp", "<cmd>BufferLinePick<cr>", desc = "Buffer Pick" },
            { "<leader>bc", "<cmd>BufferLinePickClose<cr>", desc = "Buffer Pick Close" },

            {
                "<D-k>",
                function()
                    Snacks.bufdelete()
                end,
                desc = "Close Buffer",
            },
        },

        opts = function()
            local mocha = require("catppuccin.palettes").get_palette("mocha")

            return {
                highlights = require("catppuccin.special.bufferline").get_theme({
                    custom = {
                        all = {
                            fill = { bg = mocha.mantle },
                        },
                    },
                }),

                options = {
                    indicator = { style = "underline" },
                    diagnostics = "nvim_lsp",
                    always_show_bufferline = false,

                    custom_filter = function(buf_number)
                        if vim.fn.bufname(buf_number) == "" and vim.bo[buf_number].buftype == "" then
                            return false
                        end

                        return true
                    end,

                    diagnostics_indicator = function(count, level, diagnostics_dict, context)
                        local icon = level:match("error") and " " or " "
                        return " " .. icon .. count
                    end,

                    offsets = {
                        {
                            filetype = "neo-tree",
                            text = "File Explorer",
                            text_align = "center",
                            separator = true,
                        },
                    },

                    hover = {
                        enabled = true,
                        delay = 200,
                        reveal = { "close" },
                    },

                    left_mouse_command = function(bufnr)
                        local target_win = vim.api.nvim_get_current_win()

                        -- Try current window
                        if vim.wo[target_win].winfixbuf then
                            local prev_win = vim.fn.win_getid(vim.fn.winnr("#"))

                            -- Try previous window
                            if prev_win ~= 0 and not vim.wo[prev_win].winfixbuf then
                                target_win = prev_win
                            else
                                -- Just go with first non-fixed window in current tabpage
                                for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
                                    if not vim.wo[win].winfixbuf then
                                        target_win = win
                                        break
                                    end
                                end
                            end
                        end

                        -- Focus target window and attach the buffer via Neovim C-API
                        vim.api.nvim_set_current_win(target_win)
                        vim.api.nvim_win_set_buf(target_win, bufnr)
                    end,

                    close_command = function(bufnr)
                        Snacks.bufdelete(bufnr)
                    end,
                },
            }
        end,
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

        dependencies = {
            "nvim-telescope/telescope-fzf-native.nvim",
            build = "make",
        },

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

        dependencies = {
            {
                "nvzone/volt",
                lazy = true,
            },
        },

        keys = {
            {
                "<RightMouse>",
                mode = { "n", "v", "i" },
                desc = "Open context menu",

                function()
                    require("menu.utils").delete_old_menus()

                    vim.cmd.exec('"normal! \\<RightMouse>"')

                    local buf = vim.api.nvim_win_get_buf(vim.fn.getmousepos().winid)
                    local options = vim.bo[buf].ft == "neo-tree" and "neo-tree" or "default"

                    require("menu").open(options, { mouse = true })
                end,
            },
        },
    },
}

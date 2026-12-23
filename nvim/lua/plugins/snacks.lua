return {
    "folke/snacks.nvim",
    priority = 999,
    lazy = false,

    ---@type snacks.Config
    opts = {
        picker = {
            enabled = true,
            sources = {
                explorer = {
                    hidden = true,
                    ignored = true,

                    layout = {
                        preset = "sidebar",
                        cycle = false,
                        hidden = { "input" },

                        layout = {
                            width = 39,
                        },
                    },

                    actions = {
                        hide_input = function(picker)
                            picker:action("toggle_input")
                            picker:action("focus_list")
                        end,
                    },

                    win = {
                        list = {
                            wo = {
                                statuscolumn = " ",
                            },

                            keys = {
                                ["<Esc>"] = "",
                                ["q"] = "",
                            },
                        },

                        input = {
                            keys = {
                                ["<Esc>"] = { "hide_input", mode = { "n", "i" } },
                                ["q"] = { "hide_input", mode = { "n" } },
                            },
                        },
                    },
                },
            },
        },

        bufdelete = { enabled = true },
        notifier = { enabled = true },
        words = { enabled = true },
        image = { enabled = true },

        terminal = {
            enabled = true,

            win = {
                style = "terminal",
                position = "bottom",
                height = 20,

                wo = {
                    winfixbuf = true,
                    spell = false,
                    winbar = " ",
                },
            },
        },

        explorer = {
            enabled = true,
            replace_netrw = true,
            trash = true,
        },

        dashboard = {
            enabled = vim.fn.argc() == 0,
            width = 49,

            preset = {
                header = table.concat({
                    "                                                     ",
                    "  ███    ██ ███████  ██████  ██    ██ ██ ███    ███  ",
                    "  ████   ██ ██      ██    ██ ██    ██ ██ ████  ████  ",
                    "  ██ ██  ██ █████   ██    ██ ██    ██ ██ ██ ████ ██  ",
                    "  ██  ██ ██ ██      ██    ██  ██  ██  ██ ██  ██  ██  ",
                    "  ██   ████ ███████  ██████    ████   ██ ██      ██  ",
                    "                                                     ",
                    os.date(" %d-%m-%Y      %I:%M %p"),
                }, "\n"),

                keys = {
                    { icon = "󰝒 ", key = "e", desc = "New file", action = ":ene | startinsert" },
                    { icon = " ", key = "l", desc = "Last session", action = ":AutoSession restore" },
                    { icon = " ", key = "r", desc = "Recent", action = ":lua Snacks.picker.recent()" },
                    {
                        icon = "󰥨 ",
                        key = "f",
                        desc = "Find file",
                        action = ":cd $HOME/Workspace | lua Snacks.picker.files()",
                    },
                    { icon = " ", key = "w", desc = "Find word", action = ":lua Snacks.picker.grep()" },
                    { icon = " ", key = "u", desc = "Update plugins", action = ":Lazy update" },
                    {
                        icon = " ",
                        key = "s",
                        desc = "Settings",
                        action = ":e $MYVIMRC | :cd %:p:h | :lua Snacks.explorer.open()",
                    },
                    { icon = " ", key = "q", desc = "Quit", action = ":qa" },
                },
            },

            sections = {
                { section = "header" },
                { section = "keys", gap = 1, padding = 2 },

                function()
                    local stats = require("lazy").stats()
                    local v = vim.version()
                    local ms = math.floor(stats.startuptime + 0.5)
                    return {
                        align = "center",
                        padding = 1,
                        text = {
                            {
                                "⚡ Neovim " .. v.major .. "." .. v.minor .. "." .. v.patch .. " loaded ",
                                hl = "header",
                            },
                            { stats.loaded .. "/" .. stats.count, hl = "header" },
                            { " plugins in ", hl = "header" },
                            { ms .. "ms", hl = "header" },
                        },
                    }
                end,

                {
                    text = {
                        { '"Finally I don\'t have to use VSBloat" - Me', hl = "header" },
                    },

                    align = "center",
                },
            },
        },
    },

    keys = {
        -- Picker
        {
            "<leader>ff",
            function()
                Snacks.picker.files()
            end,
            desc = "Find Files",
        },
        {
            "<leader>fg",
            function()
                Snacks.picker.grep()
            end,
            desc = "Live Grep",
        },
        {
            "<leader>fb",
            function()
                Snacks.picker.buffers()
            end,
            desc = "Find Buffers",
        },

        -- Terminal
        {
            [[<D-\>]],
            mode = { "n", "t" },
            function()
                Snacks.terminal()
            end,
            desc = "Toggle Terminal",
        },
    },
}

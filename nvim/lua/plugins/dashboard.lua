return {
    {
        "goolord/alpha-nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },

        config = function()
            local alpha = require("alpha")
            local theme = require("alpha.themes.dashboard")

            theme.section.header.val = {
                "                                                     ",
                "  ███    ██ ███████  ██████  ██    ██ ██ ███    ███  ",
                "  ████   ██ ██      ██    ██ ██    ██ ██ ████  ████  ",
                "  ██ ██  ██ █████   ██    ██ ██    ██ ██ ██ ████ ██  ",
                "  ██  ██ ██ ██      ██    ██  ██  ██  ██ ██  ██  ██  ",
                "  ██   ████ ███████  ██████    ████   ██ ██      ██  ",
                "                                                     ",
                os.date("               %d-%m-%Y      %I:%M %p"),
            }

            local function button(sc, txt, keybind, keybind_opts)
                local btn = theme.button(sc, txt, keybind, keybind_opts)
                btn.opts.width = 49
                return btn
            end

            theme.section.buttons.val = {
                button("e", "󰝒  New file", ":ene <BAR> startinsert <CR>"),
                button("l", "  Last session", ":AutoSession restore<CR>"),
                button("r", "  Recent", ":lua Snacks.picker.recent()<CR>"),
                button("f", "󰥨  Find file", ":cd $HOME/Workspace | lua Snacks.picker.files()<CR>"),
                button("w", "  Find word", ":lua Snacks.picker.grep()<CR>"),
                button("u", "  Update plugins", ":Lazy update<CR>"),
                button("s", "  Settings", ":e $MYVIMRC | :cd %:p:h | :Neotree show<CR>"),
                button("q", "  Quit", ":qa<CR>"),
            }

            -- Vertically center the content, kinda hacky but it works
            theme.opts.layout[1] = {
                type = "padding",

                val = function()
                    local header_height = #theme.section.header.val
                    local btn_count = #theme.section.buttons.val
                    local btn_spacing = (theme.section.buttons.opts and theme.section.buttons.opts.spacing) or 1
                    local buttons_height = btn_count + math.max(0, btn_count - 1) * btn_spacing
                    local footer_height = type(theme.section.footer.val) == "table" and #theme.section.footer.val or 5
                    local middle_padding = theme.opts.layout[3].val or 2

                    local total_height = header_height + middle_padding + buttons_height + footer_height
                    return math.max(0, math.floor((vim.fn.winheight(0) - total_height) / 2)) - 2
                end,
            }

            vim.api.nvim_create_autocmd("User", {
                once = true,
                pattern = "LazyVimStarted",
                callback = function()
                    local stats = require("lazy").stats()
                    local version = vim.version()

                    theme.section.footer.val = {
                        "",
                        "",
                        "⚡ Neovim "
                            .. version.major
                            .. "."
                            .. version.minor
                            .. "."
                            .. version.patch
                            .. " loaded "
                            .. stats.loaded
                            .. "/"
                            .. stats.count
                            .. " plugins in "
                            .. math.floor(stats.startuptime + 0.5)
                            .. "ms",
                        "",
                        '  "Finally I don\'t have to use VSBloat" - Me',
                    }

                    pcall(vim.cmd.AlphaRedraw)
                end,
            })

            -- Update vertical padding on resize
            vim.api.nvim_create_autocmd("VimResized", {
                callback = function()
                    pcall(vim.cmd.AlphaRedraw)
                end,
            })

            alpha.setup(theme.opts)

            vim.cmd([[
                autocmd FileType alpha setlocal nofoldenable
            ]])
        end,
    },
}

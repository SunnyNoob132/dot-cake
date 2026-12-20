return {
    {
        "catppuccin/nvim",
        name = "catppuccin",
        lazy = false,
        priority = 1000,

        opts = {
            auto_integrations = true,
            no_italic = true,

            custom_highlights = function(colors)
                return {
                    SnacksDashboardHeader = { fg = colors.green },
                    SnacksDashboardIcon = { fg = colors.text },
                    SnacksDashboardDesc = { fg = colors.text },
                    SnacksDashboardKey = { fg = colors.blue },
                }
            end,
        },

        config = function(_, opts)
            require("catppuccin").setup(opts)
            vim.cmd.colorscheme("catppuccin")
        end,
    },
}

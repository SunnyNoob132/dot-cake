return {
    {
        "nvim-mini/mini.icons",
        lazy = true,
        opts = { style = "glyph" },

        init = function()
            package.preload["nvim-web-devicons"] = function()
                require("mini.icons").mock_nvim_web_devicons()
                return package.loaded["nvim-web-devicons"]
            end
        end,
    },
    {
        "brenoprata10/nvim-highlight-colors",
        event = { "BufReadPost", "BufWritePost", "BufNewFile" },

        opts = {
            render = "virtual",
            virtual_symbol = "󱓻",
            enable_tailwind = true,
            exclude_filetypes = { "lazy" },
        },
    },
    {
        "nvzone/minty",
        cmd = { "Shades", "Huefy" },
    },
    {
        "brianhuster/live-preview.nvim",
        cmd = { "LivePreview" },

        dependencies = {
            "folke/snacks.nvim",
        },

        keys = {
            { "<leader>lp", "<cmd>LivePreview start<CR>", desc = "Start live preview" },
        },

        config = function()
            require("livepreview.config").set({
                dynamic_root = true,
            })
        end,
    },
}

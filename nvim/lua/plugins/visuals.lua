return {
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
        "3rd/image.nvim",
        build = false,

        opts = {
            backend = "kitty",
            processor = "magick_cli",
        },
    },
    {
        "brianhuster/live-preview.nvim",
        cmd = { "LivePreview" },

        dependencies = {
            "nvim-telescope/telescope.nvim",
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

return {
    "folke/snacks.nvim",
    priority = 999,
    lazy = false,

    ---@type snacks.Config
    opts = {
        picker = { enabled = true },
        bufdelete = { enabled = true },
        notifier = { enabled = true },
    },

    keys = {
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
    },
}

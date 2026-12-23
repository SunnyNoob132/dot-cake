local window = vim.api.nvim_get_current_win()
local config = vim.api.nvim_win_get_config(window)

if config.relative == "" then
    return
end

vim.api.nvim_set_hl(0, "NeogitBackdrop", { bg = "#000000" })

local buf = vim.api.nvim_create_buf(false, true)

local backdrop = vim.api.nvim_open_win(buf, false, {
    relative = "editor",
    row = 0,
    col = 0,
    width = vim.o.columns,
    height = vim.o.lines,
    style = "minimal",
    border = "none",
    focusable = false,
    zindex = math.max(1, (config.zindex or 50) - 1),
})

vim.bo[buf].bufhidden = "wipe"
vim.wo[backdrop].winblend = 60
vim.wo[backdrop].winhl = "Normal:NeogitBackdrop"

vim.api.nvim_create_autocmd("WinClosed", {
    pattern = tostring(window),
    once = true,

    callback = function()
        if vim.api.nvim_win_is_valid(backdrop) then
            vim.api.nvim_win_close(backdrop, true)
        end
    end,
})

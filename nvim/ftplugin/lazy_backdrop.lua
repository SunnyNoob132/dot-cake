-- Remove border from Lazy windows
for _, win in ipairs(vim.fn.win_findbuf(vim.api.nvim_get_current_buf())) do
    vim.api.nvim_win_set_config(win, { border = "none" })
end

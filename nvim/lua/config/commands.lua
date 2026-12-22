vim.api.nvim_create_user_command("Q", "wqa!", { bang = true })

local function pick_color()
    -- Check if the cursor is already on a hex color
    local curr = vim.fn.expand("<cWORD>")
    local hr, hg, hb = curr:match("#(%x%x)(%x%x)(%x%x)")
    local applescript = "choose color"

    if hr then
        applescript = string.format(
            "choose color default color {%d, %d, %d}",
            tonumber(hr, 16) * 257,
            tonumber(hg, 16) * 257,
            tonumber(hb, 16) * 257
        )
    end

    vim.system({ "osascript", "-e", applescript }, { text = true }, function(result)
        if result.code ~= 0 or not result.stdout then
            return
        end

        local r, g, b = result.stdout:match("(%d+),%s*(%d+),%s*(%d+)")

        if not r then
            return
        end

        local hex = string.format(
            "#%02x%02x%02x",
            math.floor(tonumber(r) / 257 + 0.5),
            math.floor(tonumber(g) / 257 + 0.5),
            math.floor(tonumber(b) / 257 + 0.5)
        )

        vim.schedule(function()
            -- Replace the existing hex if the cursor is on one
            if hr then
                local line = vim.api.nvim_get_current_line()
                local col = vim.api.nvim_win_get_cursor(0)[2] + 1
                local s, e = line:find("#%x%x%x%x%x%x")

                while s and not (col >= s and col <= e) do
                    s, e = line:find("#%x%x%x%x%x%x", e + 1)
                end

                if s and e then
                    local row = vim.api.nvim_win_get_cursor(0)[1] - 1
                    vim.api.nvim_buf_set_text(0, row, s - 1, row, e, { hex })
                    return
                end
            end

            vim.api.nvim_put({ hex }, "c", true, true)
        end)
    end)
end

vim.api.nvim_create_user_command("Color", pick_color, { desc = "Open native color picker" })

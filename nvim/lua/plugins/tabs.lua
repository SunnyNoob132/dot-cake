return {
    {
        "willothy/nvim-cokeline",
        dependencies = { "nvim-mini/mini.icons" },
        event = { "BufReadPost", "BufWritePost", "BufNewFile", "Filetype snacks_layout_box" },

        keys = {
            { "<D-l>", "<Plug>(cokeline-focus-next)", desc = "Next Buffer" },
            { "<D-j>", "<Plug>(cokeline-focus-prev)", desc = "Prev Buffer" },
            { "<D-S-l>", "<Plug>(cokeline-switch-next)", desc = "Move Buffer Right" },
            { "<D-S-j>", "<Plug>(cokeline-switch-prev)", desc = "Move Buffer Left" },
            { "<leader>bp", "<Plug>(cokeline-pick-focus)", desc = "Buffer Pick" },
            { "<leader>bc", "<Plug>(cokeline-pick-close)", desc = "Buffer Pick Close" },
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
            local is_picking_focus = require("cokeline.mappings").is_picking_focus
            local is_picking_close = require("cokeline.mappings").is_picking_close

            local function get_active_bg(buffer)
                if buffer.diagnostics.errors > 0 then
                    return mocha.red
                elseif buffer.diagnostics.warnings > 0 then
                    return mocha.yellow
                elseif buffer.diagnostics.infos > 0 then
                    return mocha.sky
                elseif buffer.diagnostics.hints > 0 then
                    return mocha.teal
                else
                    return mocha.blue
                end
            end

            local active_fg = mocha.crust
            local inactive_bg = mocha.mantle
            local inactive_fg = mocha.overlay2

            local last_active_bufnr = vim.api.nvim_get_current_buf()

            local function is_active(buffer)
                local cur_buf = vim.api.nvim_get_current_buf()

                if
                    vim.bo[cur_buf].buftype == ""
                    and vim.fn.bufname(cur_buf) ~= ""
                    and vim.bo[cur_buf].filetype ~= "snacks_layout_box"
                then
                    last_active_bufnr = cur_buf
                    return buffer.is_focused
                end

                return buffer.number == last_active_bufnr
            end

            local function get_explorer_width()
                for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
                    local cfg = vim.api.nvim_win_get_config(win)

                    if cfg.relative == "" then
                        local buf = vim.api.nvim_win_get_buf(win)

                        if vim.bo[buf].filetype == "snacks_layout_box" then
                            return vim.api.nvim_win_get_width(win) + 1 -- Add 1 to account for separator column
                        end
                    end
                end

                return 0
            end

            local diag_ns = vim.api.nvim_create_namespace("cokeline_diag_hover")
            local diag_win

            local function close_diag_popup()
                if diag_win and vim.api.nvim_win_is_valid(diag_win) then
                    vim.api.nvim_win_close(diag_win, true)
                end

                diag_win = nil
            end

            local function open_diag_popup(buffer, mouse_col)
                close_diag_popup()
                local d = buffer.diagnostics

                local items = {
                    { count = d.errors, icon = " ", hl = "DiagnosticError" },
                    { count = d.warnings, icon = " ", hl = "DiagnosticWarn" },
                    { count = d.infos, icon = " ", hl = "DiagnosticInfo" },
                    { count = d.hints, icon = "󰌵 ", hl = "DiagnosticHint" },
                }

                local parts = {}
                local hls = {}
                local col = 0

                for _, item in ipairs(items) do
                    if item.count > 0 then
                        if #parts > 0 then
                            table.insert(parts, "  ")
                            col = col + 2
                        end

                        local seg = item.icon .. item.count
                        table.insert(parts, seg)
                        table.insert(hls, { hl = item.hl, start_col = col, end_col = col + #seg })
                        col = col + #seg
                    end
                end

                if #parts == 0 then
                    return
                end

                local line = " " .. table.concat(parts) .. " "
                local buf = vim.api.nvim_create_buf(false, true)
                vim.api.nvim_buf_set_lines(buf, 0, -1, false, { line })

                for _, h in ipairs(hls) do
                    vim.api.nvim_buf_set_extmark(buf, diag_ns, 0, h.start_col + 1, {
                        end_col = h.end_col + 1,
                        hl_group = h.hl,
                    })
                end

                local width = vim.fn.strdisplaywidth(line)

                diag_win = vim.api.nvim_open_win(buf, false, {
                    relative = "editor",
                    row = 1,
                    col = math.max(0, math.min(mouse_col - 1, vim.o.columns - width - 2)),
                    width = width,
                    height = 1,
                    style = "minimal",
                    border = "rounded",
                    focusable = false,
                    zindex = 100,
                })

                vim.bo[buf].bufhidden = "wipe"
            end

            return {
                show_if_buffers_are_at_least = 0,

                buffers = {
                    filter_valid = function(buffer)
                        return not (buffer.path == "" and buffer.type == "")
                    end,
                },

                mappings = {
                    cycle_prev_next = false,
                },

                sidebar = false,

                tabs = {
                    placement = "left",
                    components = {
                        -- File explorer header
                        {
                            text = function(tabpage)
                                if not tabpage.is_first then
                                    return ""
                                end

                                local w = get_explorer_width()

                                if w == 0 then
                                    return ""
                                end

                                local label = "File Explorer"
                                local left_pad = math.max(0, math.floor((w - #label) / 2))
                                local right_pad = math.max(0, w - #label - left_pad)
                                return string.rep(" ", left_pad) .. label .. string.rep(" ", right_pad)
                            end,

                            fg = mocha.text,
                            bg = mocha.mantle,
                            bold = true,
                            on_click = function() end,
                        },
                    },
                },

                default_hl = {
                    fg = function(buffer)
                        return is_active(buffer) and active_fg or inactive_fg
                    end,

                    bg = function(buffer)
                        return is_active(buffer) and get_active_bg(buffer) or inactive_bg
                    end,
                },

                components = {
                    -- Left pillcap for active tab
                    {
                        text = function(buffer)
                            return is_active(buffer) and "" or " "
                        end,

                        fg = function(buffer)
                            return get_active_bg(buffer)
                        end,

                        bg = inactive_bg,
                    },

                    -- Filetype icon
                    {
                        text = function(buffer)
                            if is_picking_focus() or is_picking_close() then
                                return buffer.pick_letter .. " "
                            else
                                return buffer.devicon.icon
                            end
                        end,

                        fg = function(buffer)
                            if is_picking_focus() then
                                return mocha.yellow
                            elseif is_picking_close() then
                                return mocha.red
                            elseif is_active(buffer) then
                                return active_fg
                            else
                                return buffer.devicon.color
                            end
                        end,

                        bold = function()
                            return is_picking_focus() or is_picking_close()
                        end,
                    },

                    -- Filename
                    {
                        text = function(buffer)
                            return buffer.unique_prefix .. buffer.filename .. " "
                        end,

                        bold = function(buffer)
                            return is_active(buffer)
                        end,
                    },

                    -- LSP diagnostics (errors / warnings / infos / hints)
                    {
                        text = function(buffer)
                            if buffer.diagnostics.errors > 0 then
                                return " " .. buffer.diagnostics.errors .. " "
                            elseif buffer.diagnostics.warnings > 0 then
                                return " " .. buffer.diagnostics.warnings .. " "
                            elseif buffer.diagnostics.infos > 0 then
                                return " " .. buffer.diagnostics.infos .. " "
                            elseif buffer.diagnostics.hints > 0 then
                                return "󰌵 " .. buffer.diagnostics.hints .. " "
                            else
                                return ""
                            end
                        end,

                        fg = function(buffer)
                            if is_active(buffer) then
                                return active_fg
                            elseif buffer.diagnostics.errors > 0 then
                                return mocha.red
                            elseif buffer.diagnostics.warnings > 0 then
                                return mocha.yellow
                            elseif buffer.diagnostics.infos > 0 then
                                return mocha.sky
                            elseif buffer.diagnostics.hints > 0 then
                                return mocha.teal
                            else
                                return inactive_fg
                            end
                        end,

                        on_mouse_enter = function(buffer, mouse_col)
                            open_diag_popup(buffer, mouse_col)
                        end,

                        on_mouse_leave = function()
                            close_diag_popup()
                        end,
                    },

                    -- Modified/close button
                    {
                        text = function(buffer)
                            return buffer.is_modified and "●" or "󰅖"
                        end,

                        fg = function(buffer)
                            if buffer.is_hovered then
                                return "#ff0000"
                            elseif is_active(buffer) then
                                return active_fg
                            end

                            return buffer.is_modified and mocha.yellow or mocha.overlay0
                        end,

                        on_click = function(_, _, _, _, buffer)
                            Snacks.bufdelete(buffer.number)
                        end,
                    },

                    -- Right pillcap for active tab
                    {
                        text = function(buffer)
                            return is_active(buffer) and "" or " "
                        end,

                        fg = function(buffer)
                            return get_active_bg(buffer)
                        end,

                        bg = inactive_bg,
                    },
                },
            }
        end,
    },
}

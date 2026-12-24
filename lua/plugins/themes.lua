local themes = { "aci", "nord", "gruvbox" }
local directory = vim.fn.stdpath("config") .. "/../waybar/themes"

local function desktop_theme()
    local name = vim.uv.fs_readlink(directory .. "/current")
    return vim.tbl_contains(themes, name) and name or "gruvbox"
end

local function setup_themes()
    vim.opt.termguicolors = true
    local current = desktop_theme()
    vim.cmd.colorscheme(current)

    vim.api.nvim_create_user_command("Theme", function()
        vim.ui.select(themes, { prompt = "Choose a theme" }, function(name)
            if name then
                vim.cmd.colorscheme(name)
            end
        end)
    end, {})

    -- Waybar replaces its current symlink atomically, so watch the parent.
    if vim.uv.fs_stat(directory) then
        local watcher = assert(vim.uv.new_fs_event())
        watcher:start(directory, {}, vim.schedule_wrap(function(err, file)
            if not err and file == "current" then
                local selected = desktop_theme()
                if selected ~= current then
                    current = selected
                    vim.cmd.colorscheme(selected)
                end
            end
        end))
        vim.api.nvim_create_autocmd("VimLeavePre", {
            callback = function() watcher:close() end,
        })
    end
end

return {
    {
        "ellisonleao/gruvbox.nvim",
        priority = 1000,
        dependencies = { "AlexvZyl/nordic.nvim" },
        config = function()
            require("gruvbox").setup({
                terminal_colors = true, -- add neovim terminal colors
                undercurl = true,
                underline = true,
                bold = true,
                italic = {
                    strings = true,
                    emphasis = true,
                    comments = true,
                    operators = false,
                    folds = true,
                },
                strikethrough = true,
                invert_selection = false,
                invert_signs = false,
                invert_tabline = false,
                inverse = true, -- invert background for search, diffs, statuslines and errors
                contrast = "", -- can be "hard", "soft" or empty string
                palette_overrides = {},
                overrides = {},
                dim_inactive = false,
                transparent_mode = false,
            })
            setup_themes()
        end,
    },
}

return {
    -- Your old themes are commented out
    -- {
    --     "catppuccin/nvim",
    --     name = "catppuccin",
    --     priority = 1000,
    --     config = function()
    --         vim.cmd.colorscheme("catppuccin")
    --     end,
    -- },
    -- {
    --     "AlexvZyl/nordic.nvim",
    --     lazy = false,
    --     priority = 1000,
    --     config = function()
    --        require("nordic").load()
    --     end,
    -- },
    -- {
    --     "Tsuzat/NeoSolarized.nvim",
    --     lazy = false,
    --     priority = 1000,
    --     config = function()
    --       vim.cmd [[ colorscheme NeoSolarized ]]
    --     end,
    -- },

    -- Correct configuration for gruvbox.nvim
    {
        "ellisonleao/gruvbox.nvim",
        priority = 1000,
        config = function()
            -- Optional: Configure gruvbox before setting the colorscheme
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
            
            -- THIS IS THE KEY LINE YOU WERE MISSING
            vim.cmd.colorscheme("gruvbox")
        end,
    },
}

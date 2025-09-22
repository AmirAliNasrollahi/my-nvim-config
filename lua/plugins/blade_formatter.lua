return {
    -- فقط vim-blade (کاملاً کافی است)
    {
        "jwalton512/vim-blade",
        ft = "blade",
        config = function()
            vim.g.blade_custom_directives = {
                "custom",
                "role",
                "permission",
                "admin",
                "auth",
                "guest",
            }

            -- تشخیص خودکار فایل‌های blade
            vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
                pattern = "*.blade.php",
                command = "set filetype=blade",
            })
        end,
    },
}

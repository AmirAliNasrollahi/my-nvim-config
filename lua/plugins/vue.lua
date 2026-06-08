return {
    {
        "neovim/nvim-lspconfig",
        opts = {
            servers = {
                -- غیرفعال کردن vtsls برای Vue
                vtsls = {
                    filetypes = { "javascript", "typescript" }, -- حذف vue از این لیست
                },
                -- تنظیم مستقیم volar
                volar = {
                    filetypes = { "vue" },
                    init_options = {
                        vue = {
                            hybridMode = false,  -- همین تنظیم کلیدی
                        },
                    },
                },
            },
        },
    },
}

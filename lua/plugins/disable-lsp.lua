return {
    -- غیرفعال کردن vue_ls و ts_ls به صورت اجباری
    {
        "neovim/nvim-lspconfig",
        optional = true,
        opts = {
            servers = {
                vue_ls = false,
                ts_ls = false,
                tsserver = false,
            },
        },
    },
    -- جلوگیری از نصب خودکار vue_ls
    {
        "williamboman/mason-lspconfig.nvim",
        optional = true,
        opts = {
            ensure_installed = function(ensure)
                -- حذف vue_ls از لیست نصب خودکار
                if ensure then
                    for i, server in ipairs(ensure) do
                        if server == "vue_ls" or server == "vue-language-server" then
                            table.remove(ensure, i)
                            break
                        end
                    end
                end
                return ensure
            end,
        },
    },
}

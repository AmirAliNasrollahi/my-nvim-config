return {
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
    {
        "williamboman/mason-lspconfig.nvim",
        optional = true,
        opts = {
            ensure_installed = function(ensure)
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

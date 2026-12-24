return {
    "neovim/nvim-lspconfig",
    opts = {
        vtsls = {
            filetypes = { "vue", "typescript", "javascript", "javascriptreact", "typescriptreact" },
            settings = {
                vtsls = {
                    tsserver = {
                        globalPlugins = {
                            {
                                name = "@vue/typescript-plugin",
                                location = vim.fn.stdpath("data") .. "/mason/packages/vue-language-server/node_modules/@vue/language-server",
                                languages = { "vue" },
                                configNamespace = "typescript",
                                enableForWorkspaceTypeScriptVersions = true,
                            },
                        },
                    },
                    vue = {
                        hybridMode = true,
                    },
                },
            },
        },
    },
}

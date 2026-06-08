-- Autocommand برای شروع vtsls در فایل‌های Vue
vim.api.nvim_create_autocmd("FileType", {
    pattern = "vue",
    callback = function()
        vim.defer_fn(function()
            local clients = vim.lsp.get_clients({ name = "vtsls" })
            if #clients == 0 then
                -- اگر vtsls در حال اجرا نیست، شروع کن
                local bufnr = vim.api.nvim_get_current_buf()
                local root_dir = vim.fs.root(bufnr, { "package.json", ".git" }) or vim.fn.getcwd()
                
                vim.lsp.start({
                    name = "vtsls",
                    cmd = { "vtsls", "--stdio" },
                    root_dir = root_dir,
                    settings = {
                        vtsls = {
                            tsserver = {
                                globalPlugins = {
                                    {
                                        name = "@vue/typescript-plugin",
                                        location = vim.fn.stdpath("data") .. "/mason/packages/vue-language-server/node_modules/@vue/language-server",
                                        languages = { "vue" },
                                        configNamespace = "typescript",
                                    },
                                },
                            },
                        },
                    },
                })
            end
        end, 100)
    end,
})
return {
    {
        "neovim/nvim-lspconfig",
        opts = {
            servers = {
                ts_ls = false,
            },
        },
    },
    
    -- راه‌اندازی اجباری vtsls برای فایل‌های Vue
    {
        "neovim/nvim-lspconfig",
        config = function()
            local lspconfig = require("lspconfig")
            local capabilities = require("cmp_nvim_lsp").default_capabilities()
            
            -- تنظیم vtsls با vue در filetypes
            lspconfig.vtsls.setup({
                capabilities = capabilities,
                filetypes = { "vue", "typescript", "javascript", "javascriptreact", "typescriptreact" },
                single_file_support = true,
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
            })
        end,
    },
    
    -- Autocommand برای شروع اجباری vtsls در فایل‌های Vue
    {
        "nvim-lua/plenary.nvim",
        lazy = true,
    },
}


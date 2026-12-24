return {
    { "williamboman/mason.nvim", opts = {} },
    {
        "neovim/nvim-lspconfig",
        dependencies = { "hrsh7th/cmp-nvim-lsp" },
        config = function(_, opts)
            vim.lsp.config("*", {
                capabilities = require("cmp_nvim_lsp").default_capabilities(),
            })
            vim.lsp.config("vtsls", opts.vtsls)
            vim.lsp.config("laravel_ls", {
                workspace_required = true,
                on_init = function(client)
                    -- Laravel LS can crash on ordinary PHP definition requests.
                    client.server_capabilities.definitionProvider = false
                end,
            })

            vim.keymap.set("n", "I", vim.lsp.buf.hover)
            vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
            vim.keymap.set("n", "<leader>gd", vim.lsp.buf.definition, { desc = "Go to definition" })
            vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action)
        end,
    },
    {
        "williamboman/mason-lspconfig.nvim",
        dependencies = { "williamboman/mason.nvim", "neovim/nvim-lspconfig" },
        config = function()
            local exclude = { "phpactor", "ts_ls", "vue_ls" }
            if vim.fn.executable("golangci-lint") == 0 then
                table.insert(exclude, "golangci_lint_ls")
            end
            require("mason-lspconfig").setup({
                ensure_installed = {
                    "lua_ls", "ast_grep", "golangci_lint_ls", "gopls", "html",
                    "intelephense", "laravel_ls", "vtsls",
                },
                automatic_enable = { exclude = exclude },
            })
        end,
    },
}

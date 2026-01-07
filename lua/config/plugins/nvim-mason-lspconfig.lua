return {
    {
        "mason-org/mason-lspconfig.nvim",
        dependencies = {
            { "mason-org/mason.nvim", opts = {} },
            "neovim/nvim-lspconfig",
        },

        opts = {
            ensure_installed = {
                "clangd",
                "ts_ls",
                "tailwindcss",
                "lua_ls",
                "rust_analyzer",
                "gopls",
                "golangci_lint_ls",
                "svelte",
                "html",
                "cssls",
            },
        },

        config = function(_, opts)
            local capabilities = require("cmp_nvim_lsp").default_capabilities()

            local on_attach = function(_, bufnr)
                local o = { noremap = true, silent = true, buffer = bufnr }
                local keymap = vim.keymap.set

                keymap("n", "gd", vim.lsp.buf.definition, o)
                keymap("n", "gr", vim.lsp.buf.references, o)
                keymap("n", "K", vim.lsp.buf.hover, o)

                -- vim.api.nvim_create_autocmd("BufWritePre", {
                --     buffer = bufnr,
                --     callback = function()
                --         vim.cmd("silent! Neoformat");
                --     end,
                -- })
            end

            vim.lsp.config['ts_ls'] = {
                capabilities = capabilities,
                on_attach = on_attach,
                settings = {}
            }
            vim.lsp.config.svelte = {
                capabilities = capabilities,
                on_attach = on_attach,
                settings = {}
            }
            vim.lsp.config.lua_ls = {
                capabilities = capabilities,
                on_attach = on_attach,
                settings = {}
            }
            vim.lsp.config.tailwindcss = {
                capabilities = capabilities,
                on_attach = on_attach,
                settings = {}
            }
            vim.lsp.config.html = {
                capabilities = capabilities,
                on_attach = on_attach,
                settings = {}
            }
            vim.lsp.config.cssls = {
                capabilities = capabilities,
                on_attach = on_attach,
                settings = {}
            }

            require("mason").setup()
            require("mason-lspconfig").setup(opts)
        end,
    },
}

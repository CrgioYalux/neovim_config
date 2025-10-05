-- local function map_to_object(tbl, fn)
--     local new_tbl = {}
--     for i, v in ipairs(tbl) do
--         local key, value = fn(v, i)
--         new_tbl[key] = value
--     end
--     return new_tbl
-- end
--
-- local on_attach = function(_, bufnr)
--     local nmap = function(keys, func, desc)
--         if desc then
--             desc = 'LSP: ' .. desc
--         end
--
--         vim.keymap.set('n', keys, func, { buffer = bufnr, desc = desc })
--     end
--
--     nmap('gd', vim.lsp.buf.definition, '[G]oto [D]efinition')
--     nmap('gr', require('telescope.builtin').lsp_references, '[G]oto [R]eferences')
--     nmap('K', vim.lsp.buf.hover, 'Hover Documentation')
--     nmap('<leader>D', vim.lsp.buf.type_definition, 'Type [D]efinition')
--
--     vim.api.nvim_buf_create_user_command(bufnr, 'Format', function(_)
--         vim.lsp.buf.format()
--     end, { desc = 'Format current buffer with LSP ' })
-- end
--
-- local servers = map_to_object(
--     { "clangd", "ts_ls", "tailwindcss", "lua_ls", "rust_analyzer", "gopls", "golangci_lint_ls" }, function(v)
--         return v, {
--             [v] = {
--                 capabilites = require('cmp_nvim_lsp').default_capabilities(vim.lsp.protocol
--                     .make_client_capabilities()),
--                 settings = {},
--                 on_attach = on_attach
--             }
--         }
--     end
-- )
return {
    {
        "mason-org/mason-lspconfig.nvim",
        opts = {
            ensure_installed = { "clangd", "ts_ls", "tailwindcss", "lua_ls", "rust_analyzer", "gopls", "golangci_lint_ls", "svelte", "html", "cssls" }
        },
        dependencies = {
            { "mason-org/mason.nvim", opts = {} },
            "neovim/nvim-lspconfig",
        },
    }
}

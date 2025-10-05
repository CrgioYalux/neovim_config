require('config.lazy');

vim.opt.shiftwidth = 4;
vim.opt.clipboard = "unnamedplus";
vim.opt.number = true;
vim.opt.relativenumber = true;
vim.g.termguicolors = true

vim.opt.mouse = 'a'
vim.opt.hlsearch = false
vim.opt.completeopt = 'menuone,noselect'
vim.opt.undofile = false
vim.opt.updatetime = 250
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.number = true
vim.opt.signcolumn = 'yes'
vim.opt.breakindent = true
vim.opt.relativenumber = true
vim.opt.linebreak = true
vim.opt.breakat = ' '
vim.opt.clipboard = 'unnamedplus'
vim.opt.linespace = 2
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.autoindent = true
vim.opt.background = 'dark'

vim.cmd [[ colorscheme nordbones ]]

-- vim.cmd [[hi @function.builtin.lua guifg=yellow]] -- pretty cool


-- Some remaps
vim.keymap.set("n", "<space><space>x", "<cmd>source %<CR>");
vim.keymap.set("n", "-", "<cmd>Oil<CR>");

-- Telescope
local builtin = require('telescope.builtin');
vim.keymap.set("n", "<leader>ff", builtin.find_files, {});
vim.keymap.set("n", "<leader>fg", builtin.live_grep, {});
vim.keymap.set("n", "<leader><space>", builtin.buffers, {});
vim.keymap.set("n", "<leader>fh", builtin.help_tags, {});
vim.keymap.set("n", "<leader>sw", builtin.grep_string, {});

-- Neoformat
vim.keymap.set("n", "<leader>l", "<cmd>Neoformat<CR>", { noremap = true, silent = true });

-- Diagnostics
vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float);

vim.api.nvim_create_autocmd('TextYankPost', {
    desc = 'Highlight when yanking (copying) text',
    group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
    callback = function()
        vim.highlight.on_yank()
    end,
});

local lspconfig = require('lspconfig')

local on_attach = function(_, bufnr)
    local opts = { noremap = true, silent = true, buffer = bufnr }
    local keymap = vim.keymap.set

    keymap("n", "gd", vim.lsp.buf.definition, opts)
    keymap("n", "gr", vim.lsp.buf.definition, opts)
end

lspconfig.ts_ls.setup({ on_attach = on_attach })
lspconfig.svelte.setup({ on_attach = on_attach })
lspconfig.html.setup({ on_attach = on_attach })
lspconfig.cssls.setup({ on_attach = on_attach })

-- Neoformat

vim.g.neoformat_enabled_javascript = { "prettier" }
vim.g.neoformat_enabled_typescript = { "prettier" }
vim.g.neoformat_enabled_typescriptreact = { "prettier" }
vim.g.neoformat_enabled_javascriptreact = { "prettier" }
vim.g.neoformat_enabled_html = { "prettier" }
vim.g.neoformat_enabled_css = { "prettier" }
vim.g.neoformat_enabled_json = { "prettier" }
vim.g.neoformat_enabled_lua = { "prettier" }

vim.g.neoformat_prettier = {
    exe = "prettier",
    args = { "--use-tabs", "false", "--tab-width", "4" },
    stdin = 1
}

return {
    {
        "nvim-treesitter/nvim-treesitter",
        branch = 'master',
        lazy = false,
        build = ":TSUpdate",
        -- whenever we update this plugin, we want lazy to call nvim-treesitter `update` command -
        -- this way, when we get new queries downloaded, we re-build new parsers to make sure they match
        config = function()
            require('nvim-treesitter.configs').setup {
                modules = {},
                ensure_installed = { "c", "lua", "typescript", "vim", "vimdoc", "query", "markdown", "markdown_inline", "svelte" },
                sync_install = false,
                auto_install = false,
                ignore_install = {},
                highlight = {
                    enable = true,
                    -- list of language that will be disabled
                    -- disable = { },
                    -- Or use a function for more flexibility, e.g. to disable slow treesitter highlight for large files
                    disable = function(lang, buf)
                        -- local max_filesize = 100 * 1024 -- 100 KB
                        -- local ok1, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))

                        -- if ok1 and stats and stats.size > max_filesize then
                        --     return true
                        -- end

                        local ok2, parser = pcall(vim.treesitter.get_parser, buf, lang)

                        return not ok2 or not parser
                    end,
                    additional_vim_regex_highlighting = false,
                },
            }
        end,
    }
}

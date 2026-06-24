return {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
        "hrsh7th/cmp-nvim-lsp",
        -- { "antosha417/nvim-lsp-file-operations", config = true },
        -- { "folke/neodev.nvim", opts = {} },
      },

      config = function()
            vim.lsp.set_log_level("off")

            vim.diagnostic.config({
                signs = {
                text = {
                    [vim.diagnostic.severity.ERROR] = "",
                    [vim.diagnostic.severity.WARN] = "",
                    [vim.diagnostic.severity.INFO] = "",
                    [vim.diagnostic.severity.HINT] = "",
                },
                },
                virtual_text = true,
                underline = true,
                severity_sort = true,
            })

            vim.lsp.config('clangd', {
                cmd = { vim.fn.stdpath("config") .. "/lua/lsp/clangd-wrapper.sh" },
            })

            vim.lsp.enable({ 'pyright', 'clangd', 'r_language_server' })
      end
}

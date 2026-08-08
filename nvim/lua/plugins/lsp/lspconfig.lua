-- Language Server Protocol (LSP)
return {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },

    dependencies = {
        "williamboman/mason.nvim",
        "williamboman/mason-lspconfig.nvim",
        "hrsh7th/cmp-nvim-lsp",
        { "antosha417/nvim-lsp-file-operations", config = true },
        { "folke/lazydev.nvim", ft = "lua", opts = {} },
    },

    config = function()
        local mason_lspconfig = require("mason-lspconfig")
        local cmp_nvim_lsp = require("cmp_nvim_lsp")
        local keymap = vim.keymap

        vim.api.nvim_create_autocmd("LspAttach", {
            group = vim.api.nvim_create_augroup("UserLspConfig", {
                clear = true,
            }),

            callback = function(event)
                local function opts(description)
                    return {
                        desc = description,
                        buffer = event.buf,
                        silent = true,
                    }
                end

                keymap.set("n", "K", vim.lsp.buf.hover, opts("Show documentation"))
                keymap.set("n", "gR", "<cmd>Telescope lsp_references<CR>", opts("Show LSP references"))
                keymap.set("n", "gD", vim.lsp.buf.declaration, opts("Go to declaration"))
                keymap.set("n", "gd", "<cmd>Telescope lsp_definitions<CR>", opts("Show LSP definitions"))
                keymap.set("n", "gi", "<cmd>Telescope lsp_implementations<CR>", opts("Show LSP implementations"))
                keymap.set("n", "gt", "<cmd>Telescope lsp_type_definitions<CR>", opts("Show LSP type definitions"))
                keymap.set({ "n", "v" }, "ga", vim.lsp.buf.code_action, opts("Show available code actions"))
            end,
        })

        local capabilities = cmp_nvim_lsp.default_capabilities()

        local no_diagnostics = {
            ["textDocument/publishDiagnostics"] = function()
                return nil
            end,
        }

        -- Settings inherited by every LSP configuration.
        vim.lsp.config("*", {
            capabilities = capabilities,
            handlers = no_diagnostics,
        })

        vim.lsp.config("lua_ls", {
            settings = {
                Lua = {
                    diagnostics = {
                        globals = { "vim" },
                    },

                    completion = {
                        callSnippet = "Replace",
                    },
                },
            },
        })

        vim.lsp.config("pylsp", {
            settings = {
                pylsp = {
                    plugins = {
                        pycodestyle = { enabled = true },
                        pyflakes = { enabled = true },
                        pylint = { enabled = true },
                        mccabe = { enabled = true },
                        rope_completion = { enabled = true },
                    },
                },
            },
        })

        vim.lsp.config("clangd", {
            init_options = {
                fallbackFlags = { "-std=c11" },
            },
        })

        vim.lsp.config("rust_analyzer", {
            settings = {
                ["rust-analyzer"] = {
                    cargo = {
                        allFeatures = true,
                    },

                    check = {
                        command = "clippy",
                    },
                },
            },
        })

        mason_lspconfig.setup({
            ensure_installed = {
                "lua_ls",
                "pylsp",
                "clangd",
                "rust_analyzer",
            },

            automatic_enable = true,
        })
    end,
}
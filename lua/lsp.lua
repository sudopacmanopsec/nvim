-- CMP CAPABILITIES
local capabilities = require("cmp_nvim_lsp").default_capabilities()

vim.lsp.config("*", {
    capabilities = capabilities,
})

-- LUA
vim.lsp.config("lua_ls", {
    settings = {
        Lua = {
            runtime = {
                version = "LuaJIT",
            },
            diagnostics = {
                globals = { "vim" },
            },
            workspace = {
                checkThirdParty = false,
                library = {
                    vim.env.VIMRUNTIME,
                },
            },
            telemetry = {
                enable = false,
            },
        },
    },
})

-- CLANG
vim.lsp.config("clangd", {
    cmd = {
        "/run/current-system/sw/bin/clangd",
        "--background-index",
        "--header-insertion=never",
        "--completion-style=detailed",
        "--function-arg-placeholders=0",
        "--query-driver=/run/current-system/sw/bin/cc,/run/current-system/sw/bin/c++,/nix/store/*-gcc-wrapper-*/bin/gcc*,/nix/store/*-clang-wrapper-*/bin/clang*",
    },

    filetypes = {
        "c",
        "cpp",
        "objc",
        "objcpp",
    },

    root_markers = {
        "compile_commands.json",
        ".clangd",
        "configure.ac",
        "Makefile",
        ".git",
    },
})

-- NIXD
vim.lsp.config("nixd", {
    settings = {
        nixd = {
            formatting = {
                command = { "alejandra" },
            },
        },
    },
})

vim.api.nvim_create_autocmd("CursorHold", {
    callback = function()
        if vim.fn.mode() == "n" then
            vim.diagnostic.open_float({
                scope = "cursor",
                border = "rounded",
                focus = false,
            })
        end
    end,
})

-- ENABLE LANGUAGE SERVERS
vim.lsp.enable({
    "nixd",
    "lua_ls",
    "clangd",
    "zls",
    "gopls",
})

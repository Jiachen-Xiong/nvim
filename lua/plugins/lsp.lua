-- C/C++：clangd（使用 PATH 上的 clangd，不经 mason）。

return {
    {
        "neovim/nvim-lspconfig",
        opts = {
            -- C/C++ 不显示参数名 inlay hint。
            inlay_hints = {
                exclude = { "vue", "c", "cpp", "objc", "objcpp", "cuda" },
            },
            servers = {
                clangd = {
                    mason = false,
                    cmd = {
                        "clangd",
                        "--background-index",
                        "--clang-tidy",
                        "--header-insertion=never",
                        "--completion-style=detailed",
                    },
                    root_markers = { ".clangd", "compile_commands.json", "compile_flags.txt", ".git" },
                    init_options = {
                        clangdFileStatus = true,
                    },
                    keys = {
                        { "<leader>ch", "<cmd>LspClangdSwitchSourceHeader<cr>", desc = "Switch Source/Header (C/C++)" },
                    },
                },
                -- Makefile 补全/诊断（autotools-language-server，经 mason 安装）。
                autotools_ls = {},
            },
        },
    },
}

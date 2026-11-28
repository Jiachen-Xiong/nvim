-- Rust 调试：Windows 下 codelldb 的 liblldb 在 bin/liblldb.dll，
-- LazyVim rust extra 按 Linux/macOS 拼成 opt/lldb/lib/liblldb.dylib。
-- init 先写入正确适配器，extra 的 config 用 tbl_deep_extend("keep") 合并时保留本值。

return {
    {
        "mrcjkb/rustaceanvim",
        init = function()
            if vim.fn.has("win32") == 0 then
                return
            end

            local mason = vim.fs.joinpath(vim.fn.stdpath("data"), "mason")
            local codelldb = vim.fs.joinpath(mason, "packages", "codelldb", "extension", "adapter", "codelldb.exe")
            local liblldb = vim.fs.joinpath(mason, "packages", "codelldb", "extension", "lldb", "bin", "liblldb.dll")

            vim.g.rustaceanvim = vim.tbl_deep_extend("force", vim.g.rustaceanvim or {}, {
                dap = {
                    adapter = {
                        type = "server",
                        port = "${port}",
                        host = "127.0.0.1",
                        executable = {
                            command = codelldb,
                            args = { "--liblldb", liblldb, "--port", "${port}" },
                        },
                    },
                },
            })
        end,
    },
}
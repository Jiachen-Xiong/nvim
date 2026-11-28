-- 文件浏览器（<leader>e）：<Tab> 与 <CR> 一致，目录展开、文件打开。

return {
    {
        "folke/snacks.nvim",
        opts = {
            picker = {
                -- 启动页 Projects 等 picker 历史库用 sqlite；Windows 缺库时会同步联网下载
                -- sqlite3.dll，网络差时整个界面卡死。直接用系统自带的 winsqlite3.dll。
                db = {
                    sqlite3_path = vim.fs.joinpath(
                        vim.env.SystemRoot or "C:\\Windows",
                        "System32",
                        "winsqlite3.dll"
                    ),
                },
                sources = {
                    explorer = {
                        win = {
                            list = {
                                keys = {
                                    ["<Tab>"] = "confirm",
                                },
                            },
                        },
                    },
                },
            },
        },
    },
}

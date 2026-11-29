-- 文件浏览器（<leader>e）：<Tab> 与 <CR> 一致，目录展开、文件打开。

-- 启动页 Projects 等 picker 历史库用 sqlite；Windows 缺库时会同步联网下载
-- sqlite3.dll，网络差时整个界面卡死，直接用系统自带的 winsqlite3.dll。
-- Linux 默认按 "sqlite3" 找 libsqlite3.so，而发行版一般只有 .so.0，显式指定。
local sqlite3_path
if vim.fn.has("win32") == 1 then
    sqlite3_path = vim.fs.joinpath(vim.env.SystemRoot or "C:\\Windows", "System32", "winsqlite3.dll")
elseif vim.fn.has("linux") == 1 then
    sqlite3_path = "libsqlite3.so.0"
end

return {
    {
        "folke/snacks.nvim",
        opts = {
            picker = {
                db = sqlite3_path and { sqlite3_path = sqlite3_path } or nil,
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

-- 文件浏览器（<leader>E）：yazi 浮窗，从当前缓冲区文件所在目录开始；
-- 没有文件名（启动页等）时 expand("%:p:h") 回退到 nvim 当前目录。
-- lazy.nvim 的键位先注册先得，snacks 启动时就占了 <leader>E，
-- 所以先在 snacks 的 spec 里关掉它，再由 yazi.nvim 注册。
-- <leader>e 和 <leader>fe/<leader>fE 仍是 snacks explorer。
return {
    {
        "folke/snacks.nvim",
        keys = {
            { "<leader>E", false },
        },
    },
    {
        "mikavilpas/yazi.nvim",
        version = "*",
        event = "VeryLazy",
        keys = {
            {
                "<leader>E",
                function()
                    require("yazi").yazi(nil, vim.fn.expand("%:p:h"))
                end,
                desc = "文件浏览器 yazi（当前文件目录）",
            },
        },
        opts = {},
    },
}

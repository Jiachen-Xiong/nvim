-- 界面美化：彩虹括号、Markdown 渲染、光标拖尾、折叠。

return {
    -- 启动即加载：FileType 之后再加载会漏掉已打开的缓冲区。
    {
        "HiPhish/rainbow-delimiters.nvim",
    },
    {
        "MeanderingProgrammer/render-markdown.nvim",
        ft = "markdown",
        opts = {},
    },
    {
        "sphamba/smear-cursor.nvim",
    },
    {
        "kevinhwang91/nvim-ufo",
        dependencies = { "kevinhwang91/promise-async" },
        opts = {},
    },
}
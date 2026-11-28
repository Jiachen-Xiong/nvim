-- 界面美化：彩虹括号、Markdown 就地渲染。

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
}
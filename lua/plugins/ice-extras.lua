-- 借鉴 IceNvim 补充的三个小插件：LSP 进度、分割线高亮、滚动条。
-- 只选本配置原本没有、且不与 LazyVim 键位冲突的；其余（lspsaga、neogit、
-- markdown-preview 等）与现有功能重复或冲突，未采用。

return {
    -- 右下角显示 LSP 索引进度（clangd / rust-analyzer 等）。
    {
        "j-hui/fidget.nvim",
        event = "VeryLazy",
        opts = {},
    },
    -- 分屏分割线高亮：当前窗口边线用主题蓝，静态无动画。
    {
        "nvim-zh/colorful-winsep.nvim",
        opts = {
            border = "single",
            animate = { enabled = false },
            colors = { "#7aa2f7" },
        },
    },
    -- 右侧悬浮滚动条：只在当前窗口显示，半透明。
    {
        "dstein64/nvim-scrollview",
        main = "scrollview",
        opts = {
            excluded_filetypes = {
                "snacks_dashboard",
                "snacks_picker_list",
                "snacks_picker_input",
                "snacks_notif",
                "snacks_terminal",
                "noice",
                "trouble",
                "lazy",
                "mason",
            },
            current_only = true,
            winblend = 50,
            base = "right",
            column = 1,
        },
    },
}

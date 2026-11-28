-- which-key 菜单中文化：通过 opts.spec 追加，LazyVim 用 opts_extend 合并，
-- 后加入的条目优先，因此这里的中文描述会覆盖英文显示（只改显示，不改键位）。
-- 叶子键位描述由 lua/config/keymap_zh.lua 自动生成（来源 KEYMAPS.md）。

local groups = {
    { "<leader><tab>", group = "标签页" },
    { "<leader>c", group = "代码" },
    { "<leader>d", group = "调试" },
    { "<leader>dp", group = "性能分析" },
    { "<leader>f", group = "文件/查找" },
    { "<leader>g", group = "Git" },
    { "<leader>gh", group = "代码块" },
    { "<leader>q", group = "退出/会话" },
    { "<leader>s", group = "搜索" },
    { "<leader>sn", group = "通知/消息" },
    { "<leader>u", group = "界面" },
    { "<leader>x", group = "诊断/快速修复" },
    { "[", group = "上一个" },
    { "]", group = "下一个" },
    { "g", group = "跳转" },
    { "gs", group = "环绕" },
    { "z", group = "折叠" },
    -- b / w 在 LazyVim 里是动态展开菜单，保留原展开函数，只换描述
    {
        "<leader>b",
        group = "缓冲区",
        expand = function()
            return require("which-key.extras").expand.buf()
        end,
    },
    {
        "<leader>w",
        group = "窗口",
        proxy = "<c-w>",
        expand = function()
            return require("which-key.extras").expand.win()
        end,
    },
}

return {
    {
        "folke/which-key.nvim",
        opts = {
            spec = vim.list_extend(groups, require("config.keymap_zh")),
        },
    },
}
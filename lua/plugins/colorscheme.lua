-- 芙宁娜背景：Windows Terminal 显示壁纸，Neovim 背景透明不遮挡。
-- sidebars/floats 也要透明，否则文件浏览器等窗口弹出时先画成实心深色块。

return {
    {
        "folke/tokyonight.nvim",
        opts = {
            transparent = true,
            styles = {
                sidebars = "transparent",
                floats = "transparent",
            },
        },
    },
}
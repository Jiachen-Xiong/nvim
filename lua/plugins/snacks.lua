-- 文件浏览器（<leader>e）：<Tab> 与 <CR> 一致，目录展开、文件打开。

return {
    {
        "folke/snacks.nvim",
        opts = {
            picker = {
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

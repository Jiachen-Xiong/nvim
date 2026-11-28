-- 全局选项，在插件加载前生效。

-- curl 配置目录（curl/.curlrc 关闭证书吊销检查）。
vim.env.CURL_HOME = vim.fs.joinpath(vim.fn.stdpath("config"), "curl")

-- 4 空格缩进。
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4

-- 80 列竖线。
vim.opt.colorcolumn = "80"

-- 编码识别：UTF-8、GBK、GB18030（Keil/MDK 工程源码）。
vim.opt.fileencodings = "ucs-bom,utf-8,gbk,gb18030,latin1"

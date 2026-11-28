# Neovim 配置（Windows）

基于 [LazyVim](https://github.com/LazyVim/LazyVim)。

## 安装

1. 安装 [Neovim](https://github.com/neovim/neovim/releases) 0.11 及以上（当前 0.12.6）。
2. 安装 `git`、`curl`、`tar`，以及 C 编译器（`gcc` 或 `clang`，用于编译 treesitter parser）。
3. 安装 clangd（随 LLVM 提供），确保在 `PATH` 上。
4. 克隆到配置目录：

   ```powershell
   git clone <repo-url> "$env:LOCALAPPDATA\nvim"
   ```

5. 复制全局 clang-format 风格文件：

   ```powershell
   Copy-Item clang-format "$env:USERPROFILE\.clang-format"
   ```

6. 启动 `nvim`，首次启动自动安装插件、treesitter parser 和 mason 工具。

## 键位

| 按键 | 功能 |
| --- | --- |
| `<Tab>` | 确认补全候选 |
| `<Enter>` | 换行 |
| `<leader>e` | 文件浏览器 |
| `<leader>ch` | C/C++ 源文件与头文件切换 |
| `gd` / `gD` / `gr` / `gI` / `gy` | 定义 / 声明 / 引用 / 实现 / 类型定义 |
| `K` | 悬停文档 |
| `gra` / `grn` / `grr` | 代码操作 / 重命名 / 引用 |
| `gsa` / `gsd` / `gsr` | 环绕符号 添加 / 删除 / 替换 |

## 行为

- 4 空格缩进，80 列竖线。
- 保存时去掉文件末尾多余的空行（文件以单个换行结尾）。
- 识别 UTF-8、GBK、GB18030（Keil/MDK 工程源码）。
- 复制内容进入系统剪贴板。
- `lazy-lock.json` 固定插件版本。

## Mason

`:Mason` 安装的工具在 `%LOCALAPPDATA%\nvim-data\mason`，不写入本仓库。
新装的 LSP 需要在 `lua/plugins/lsp.lua` 的 `servers` 里启用。

## 目录

```
init.lua                 入口
lua/config/lazy.lua      lazy.nvim 与 LazyVim
lua/config/options.lua   选项
lua/config/autocmds.lua  保存补末行空行
lua/plugins/lsp.lua      clangd
lua/plugins/blink.lua    补全
lua/plugins/snacks.lua   文件浏览器
lua/plugins/surround.lua 环绕符号
clang-format             clang-format 风格
curl/.curlrc             curl 配置（关闭证书吊销检查）
```

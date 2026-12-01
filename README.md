# Neovim 配置（Windows / Debian）

基于 [LazyVim](https://github.com/LazyVim/LazyVim)。

全部快捷键（Neovim 原生 + LazyVim + 本配置）见 [KEYMAPS.md](KEYMAPS.md)。

## 安装

依赖：Neovim 0.11 及以上（当前 0.12.6）、`git`、`curl`、`tar`、`rg`、`fd`、`fzf`、C 编译器（`gcc` 或 `clang`，用于编译 treesitter parser）、clangd（随 LLVM 提供，确保在 `PATH` 上）。可选 Rust 工具链（[rustup](https://rustup.rs)，`rustup component add rust-analyzer`）。

### Windows

1. 克隆到配置目录：

   ```powershell
   git clone <repo-url> "$env:LOCALAPPDATA\nvim"
   ```

2. 复制全局 clang-format 风格文件：

   ```powershell
   Copy-Item clang-format "$env:USERPROFILE\.clang-format"
   ```

### Debian / Linux（无 sudo，装到 `~/.local`）

1. 安装 Neovim 和 rg/fd/fzf（GitHub release 二进制，版本与 Windows 端一致）：

   ```bash
   mkdir -p ~/.local/bin && cd /tmp
   curl -LO https://github.com/neovim/neovim/releases/download/v0.12.6/nvim-linux-x86_64.tar.gz
   tar xzf nvim-linux-x86_64.tar.gz -C ~/.local
   ln -sf ~/.local/nvim-linux-x86_64/bin/nvim ~/.local/bin/nvim

   curl -LO https://github.com/BurntSushi/ripgrep/releases/download/16.0.0/ripgrep-16.0.0-x86_64-unknown-linux-musl.tar.gz
   tar xzf ripgrep-16.0.0-x86_64-unknown-linux-musl.tar.gz
   cp ripgrep-16.0.0-x86_64-unknown-linux-musl/rg ~/.local/bin/

   curl -LO https://github.com/sharkdp/fd/releases/download/v10.5.2/fd-v10.5.2-x86_64-unknown-linux-musl.tar.gz
   tar xzf fd-v10.5.2-x86_64-unknown-linux-musl.tar.gz
   cp fd-v10.5.2-x86_64-unknown-linux-musl/fd ~/.local/bin/

   curl -LO https://github.com/junegunn/fzf/releases/download/v0.75.0/fzf-0.75.0-linux_amd64.tar.gz
   tar xzf fzf-0.75.0-linux_amd64.tar.gz
   mv fzf ~/.local/bin/
   ```

2. 克隆到配置目录，并复制 clang-format：

   ```bash
   git clone <repo-url> ~/.config/nvim
   cp ~/.config/nvim/clang-format ~/.clang-format
   ```

3. 重新登录（`~/.profile` 会把 `~/.local/bin` 加进 `PATH`），启动 `nvim`。

### 首次启动

自动安装插件、treesitter parser 和 mason 工具。

## 键位

| 按键 | 功能 |
| --- | --- |
| `<Tab>` | 确认补全候选 |
| `<Enter>` | 换行 |
| `<leader>e` | 文件浏览器（项目根目录） |
| `<leader>E` | 文件浏览器（yazi，当前文件目录） |
| `<leader>ch` | C/C++ 源文件与头文件切换 |
| `<leader>cR` | Rust 代码操作 |
| `<leader>dr` | Rust 调试目标（非 Rust 文件为调试 REPL） |
| `<leader>ua` | 动画开关（mini.animate） |
| `<leader>ut` | 顶部上下文开关（treesitter-context） |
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

## 界面

LazyVim 默认已带 tokyonight、lualine、bufferline、noice、snacks（仪表盘/通知/缩进线），另启用：

- treesitter-context：顶部固定显示当前函数/类的上下文，`<leader>ut` 开关。
- mini.animate：滚动、光标、窗口动画，`<leader>ua` 开关。
- rainbow-delimiters：彩虹括号。
- render-markdown：Markdown 标题、列表、代码块就地渲染。
- which-key 菜单中文化：按空格弹出的键位提示显示中文描述（`lua/config/keymap_zh.lua` 由 KEYMAPS.md 生成；LSP 等缓冲区局部键仍为英文）。
- smear-cursor：光标移动的拖尾动画（透明背景下启用 `transparent_bg`）。
- nvim-ufo：基于 treesitter 的折叠美化。
- fidget.nvim：右下角显示 LSP 索引进度（clangd / rust-analyzer 启动时）。
- colorful-winsep：分屏分割线高亮成主题蓝（静态、无动画）。
- nvim-scrollview：右侧悬浮滚动条，只在当前窗口显示，仪表盘/选择器里不出现。
- 背景：Windows Terminal 的 `profiles.defaults` 使用 `Pictures\vscode-bg\furina.jpg`（`backgroundImageOpacity` 0.15），tokyonight 开启透明（含浮窗/侧栏/内联提示），Neovim 不遮挡壁纸；Linux 端透明设置保留（无壁纸时即终端背景色）。终端设置不在本仓库。
- 启动页（snacks dashboard）：`f` 找文件、`g` 全文搜索、`r` 最近文件、`p` 项目历史；Projects 历史库 Windows 用系统 `winsqlite3.dll`、Linux 用系统 `libsqlite3.so.0`，不联网下载。
- 文件浏览器：`<leader>e` 用 snacks explorer（`LazyVim.root()` 检测项目根：LSP / `.git` / `lua/`），`<leader>E` 用 yazi 浮窗（从当前缓冲区文件所在目录开始，无文件名时用 nvim 当前目录）。yazi 里 `<C-s>` 用 snacks picker 搜索、`<C-g>` 用 grug-far 搜索替换。

## Rust

基于 LazyVim `lang.rust` extra（在 `lua/config/lazy.lua` 导入）：

- rustaceanvim 提供 rust-analyzer LSP，rust-analyzer 用 `PATH` 上的，不经 mason。
- crates.nvim：`Cargo.toml` 里补全 crate 名和版本。
- treesitter 解析 `rust`、`ron`。
- 调试：codelldb 由 mason 自动安装，dap 由 LazyVim `dap.core` extra 启用，`<leader>dr` 选择调试目标；Windows 的 liblldb 路径在 `lua/plugins/rust.lua` 修正。
- 保存时由 rust-analyzer 格式化（conform 的 LSP fallback）。

## Mason

`:Mason` 安装的工具在 Windows 的 `%LOCALAPPDATA%\nvim-data\mason`、Linux 的 `~/.local/share/nvim/mason`，不写入本仓库。
新装的 LSP 需要在 `lua/plugins/lsp.lua` 的 `servers` 里启用（Rust 例外，用 rustaceanvim）。

## 目录

```
KEYMAPS.md               全部快捷键（Neovim / LazyVim / 本配置）
init.lua                 入口
lua/config/lazy.lua      lazy.nvim 与 LazyVim（含 Rust、dap、界面 extra）
lua/config/options.lua   选项
lua/config/autocmds.lua  保存补末行空行
lua/config/keymap_zh.lua which-key 中文描述（由 KEYMAPS.md 生成）
lua/plugins/lsp.lua      clangd
lua/plugins/blink.lua    补全
lua/plugins/snacks.lua   文件浏览器（snacks explorer）
lua/plugins/yazi.lua     文件浏览器（<leader>E，yazi 浮窗）
lua/plugins/surround.lua 环绕符号
lua/plugins/rust.lua     Rust 调试适配器（Windows codelldb 路径修正）
lua/plugins/ui.lua       彩虹括号、Markdown 渲染、光标拖尾、折叠
lua/plugins/ice-extras.lua  LSP 进度、分割线高亮、滚动条（借鉴 IceNvim）
lua/plugins/colorscheme.lua  tokyonight 透明背景
lua/plugins/which-key.lua    which-key 菜单中文化
clang-format             clang-format 风格
curl/.curlrc             curl 配置（关闭证书吊销检查）
```

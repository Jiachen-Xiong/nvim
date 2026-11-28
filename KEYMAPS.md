# 快捷键总表

> 快照：2026-11-28，Neovim 0.12.6 + LazyVim 16.0.2，`<leader>` = 空格（LazyVim 默认）。
> 第二章的 433 条映射由运行中的 Neovim 通过 `nvim_get_keymap()` 导出，覆盖 LazyVim、插件和本仓库的全部**全局**映射。
> 第一章补充不在全局表里的**缓冲区局部**键（LSP、补全、启动页、选择器）。
> 装了新插件后，重新在 Neovim 里执行 `:map` 即可得到最新全量列表。

## 图例

- 模式：`n` 普通，`x` 可视，`s` 选择，`o` 操作符等待，`i` 插入，`t` 终端，`c` 命令行
- `<leader>` = 空格
- `<Lua>` = 由插件 Lua 回调执行；其余列是映射到的按键序列或命令
- 第二章的“说明”为插件作者原文（英文）

## 一、本配置的键位

### 1.1 本仓库显式配置的键

| 键 | 模式 | 作用 | 出处 |
| --- | --- | --- | --- |
| `<leader>e` / `<leader>E` | n | 文件浏览器（项目根目录 / 当前目录） | LazyVim snacks explorer |
| `<Tab>` | i | 确认补全候选（super-tab 预设） | blink.cmp（缓冲区局部） |
| `<Enter>` | i | 普通换行（super-tab 不占用 Enter） | 同上 |
| `<leader>ch` | n | C/C++ 源文件 ↔ 头文件切换 | clangd 配置（C/C++ 缓冲区局部） |
| `gsa` | n / x | 添加环绕符号 | mini.surround |
| `gsd` | n / x | 删除环绕符号 | mini.surround |
| `gsr` | n / x | 替换环绕符号 | mini.surround |
| `gsh` | n | 无延迟高亮 | mini.surround |
| `gsf` / `gsF` | n | 查找右侧 / 左侧环绕 | mini.surround |
| `gsn` | n | 增加 / 减少查找行数 | mini.surround |
| `<leader>dr` | n | Rust 调试目标（debuggables） | LazyVim rust extra（Rust 缓冲区局部） |
| `<leader>cR` | n | Rust 代码操作；非 Rust 文件为“重命名文件” | LazyVim rust extra / LSP |
| `<leader>ua` | n | 开关 mini.animate 动画 | LazyVim ui.mini-animate extra |
| `<leader>ut` | n | 开关 treesitter-context 顶部上下文 | LazyVim ui.treesitter-context extra |

### 1.2 只在特定窗口生效的局部键

**补全（插入模式，blink.cmp 的 `super-tab` 预设）**

| 键 | 作用 |
| --- | --- |
| `<Tab>` | 有候选时确认；snippet 中跳转；否则原样 Tab |
| `<S-Tab>` | snippet 反向跳转 |
| `<C-space>` | 显示候选 / 显示文档 / 收起文档 |
| `<C-e>` | 取消补全 |
| `<Up>` / `<Down>` | 上一个 / 下一个候选 |
| `<C-p>` / `<C-n>` | 上一个 / 下一个候选（无候选时回退原义） |
| `<C-b>` / `<C-f>` | 文档向上 / 向下滚动 |
| `<C-k>` | 显示 / 收起函数签名 |

**LSP（打开支持对应能力的文件时，缓冲区局部，LazyVim 默认）**

| 键 | 作用 |
| --- | --- |
| `gd` | 跳转定义 |
| `gD` | 跳转声明 |
| `gr` | 引用列表 |
| `gI` | 跳转实现 |
| `gy` | 跳转类型定义 |
| `K` | 悬浮文档 |
| `gK` | 签名帮助 |
| `<C-k>`（插入） | 签名帮助 |
| `<leader>ca` | 代码操作（n / x） |
| `<leader>cr` | 重命名 |
| `<leader>cA` | Source Action |
| `<leader>co` | 整理 import |
| `<leader>cc` | 运行 codelens |
| `<leader>cC` | 刷新 codelens |
| `<leader>cl` | LSP 信息 |
| `]]` / `[[` | 下一个 / 上一个引用（Snacks words） |
| `<a-n>` / `<a-p>` | 下一个 / 上一个引用（不跳窗） |
| `<leader>cd` | 当前行诊断（全局表里也有） |
| `<leader>cf` | 格式化（n / x，全局表里也有） |

**启动页（snacks dashboard）**

| 键 | 作用 |
| --- | --- |
| `f` | 查找文件 |
| `n` | 新建文件 |
| `g` | 全文搜索 |
| `r` | 最近文件 |
| `c` | 打开配置目录 |
| `p` | 项目历史（Projects） |
| `s` | 恢复会话 |
| `x` | Lazy Extras |
| `l` | Lazy |
| `q` | 退出 |

**文件浏览器 / 选择器（snacks picker 窗口内）**

| 键 | 作用 |
| --- | --- |
| `<Tab>` | 文件浏览器中 = `<CR>`（本仓库自定义）；其余选择器中为下一个 |
| `<CR>` | 打开 / 确认 |
| `<Esc>` / `q` | 关闭 |
| `<C-n>` / `<C-p>`（或 `j` / `k`） | 下一个 / 上一个 |
| `<C-s>` | 水平分屏打开 |
| `<C-v>` | 垂直分屏打开 |
| `<C-t>` | 新标签页打开 |
| `<C-d>` / `<C-u>` | 列表向下 / 向上翻页 |
| `<C-b>` / `<C-f>` | 预览向上 / 向下滚动 |
| `<a-p>` | 开关预览 |
| `<a-h>` / `<a-i>` | 显示 / 隐藏隐藏文件、忽略文件 |
| `<a-m>` | 最大化 / 还原 |
| `?` | 显示全部按键帮助 |

## 二、全部已生效映射（自动导出，共 433 条）

按按键字典序排列。“说明”里的英文即插件作者的描述。

| 键 | 模式 | 说明 | 映射到 |
| --- | --- | --- | --- |
| `<leader> ` | n | Find Files (Root Dir) | `<Lua>` |
| `<leader>,` | n | Buffers | `<Lua>` |
| `<leader>-` | n | Split Window Below | `<C-W>s` |
| `<leader>.` | n | Toggle Scratch Buffer | `<Lua>` |
| `<leader>/` | n | Grep (Root Dir) | `<Lua>` |
| `<leader>:` | n | Command History | `<Lua>` |
| `<leader><Tab><Tab>` | n | New Tab | `<Cmd>tabnew<CR>` |
| `<leader><Tab>[` | n | Previous Tab | `<Cmd>tabprevious<CR>` |
| `<leader><Tab>]` | n | Next Tab | `<Cmd>tabnext<CR>` |
| `<leader><Tab>d` | n | Close Tab | `<Cmd>tabclose<CR>` |
| `<leader><Tab>f` | n | First Tab | `<Cmd>tabfirst<CR>` |
| `<leader><Tab>l` | n | Last Tab | `<Cmd>tablast<CR>` |
| `<leader><Tab>o` | n | Close Other Tabs | `<Cmd>tabonly<CR>` |
| `<leader>?` | n | Buffer Keymaps (which-key) | `<Lua>` |
| `<leader>E` | n | Explorer Snacks (cwd) | ` fE` |
| `<leader>K` | n | Keywordprg | `<Cmd>norm! K<CR>` |
| `<leader>L` | n | LazyVim Changelog | `<Lua>` |
| `<leader>S` | n | Select Scratch Buffer | `<Lua>` |
| `<leader>`` | n | Switch to Other Buffer | `<Cmd>e #<CR>` |
| `<leader>bD` | n | Delete Buffer and Window | `<Cmd>:bd<CR>` |
| `<leader>bP` | n | Delete Non-Pinned Buffers | `<Cmd>BufferLineGroupClose ungrouped<CR>` |
| `<leader>bb` | n | Switch to Other Buffer | `<Cmd>e #<CR>` |
| `<leader>bd` | n | Delete Buffer | `<Lua>` |
| `<leader>bi` | n | Delete Invisible Buffers | `<Lua>` |
| `<leader>bj` | n | Pick Buffer | `<Cmd>BufferLinePick<CR>` |
| `<leader>bl` | n | Delete Buffers to the Left | `<Cmd>BufferLineCloseLeft<CR>` |
| `<leader>bo` | n | Delete Other Buffers | `<Lua>` |
| `<leader>bp` | n | Toggle Pin | `<Cmd>BufferLineTogglePin<CR>` |
| `<leader>br` | n | Delete Buffers to the Right | `<Cmd>BufferLineCloseRight<CR>` |
| `<leader>cF` | n | Format Injected Langs | `<Lua>` |
| `<leader>cF` | x | Format Injected Langs | `<Lua>` |
| `<leader>cS` | n | LSP references/definitions/... (Trouble) | `<Cmd>Trouble lsp toggle<CR>` |
| `<leader>cd` | n | Line Diagnostics | `<Lua>` |
| `<leader>cf` | n | Format | `<Lua>` |
| `<leader>cf` | x | Format | `<Lua>` |
| `<leader>cm` | n | Mason | `<Cmd>Mason<CR>` |
| `<leader>cs` | n | Symbols (Trouble) | `<Cmd>Trouble symbols toggle<CR>` |
| `<leader>dB` | n | Breakpoint Condition | `<Lua>` |
| `<leader>dC` | n | Run to Cursor | `<Lua>` |
| `<leader>dO` | n | Step Over | `<Lua>` |
| `<leader>dP` | n | Pause | `<Lua>` |
| `<leader>da` | n | Run with Args | `<Lua>` |
| `<leader>db` | n | Toggle Breakpoint | `<Lua>` |
| `<leader>dc` | n | Run/Continue | `<Lua>` |
| `<leader>de` | n | Eval | `<Lua>` |
| `<leader>de` | x | Eval | `<Lua>` |
| `<leader>dg` | n | Go to Line (No Execute) | `<Lua>` |
| `<leader>di` | n | Step Into | `<Lua>` |
| `<leader>dj` | n | Down | `<Lua>` |
| `<leader>dk` | n | Up | `<Lua>` |
| `<leader>dl` | n | Run Last | `<Lua>` |
| `<leader>do` | n | Step Out | `<Lua>` |
| `<leader>dph` | n | Toggle Profiler Highlights | `<Lua>` |
| `<leader>dpp` | n | Toggle Profiler | `<Lua>` |
| `<leader>dps` | n | Profiler Scratch Buffer | `<Lua>` |
| `<leader>dr` | n | Toggle REPL | `<Lua>` |
| `<leader>ds` | n | Session | `<Lua>` |
| `<leader>dt` | n | Terminate | `<Lua>` |
| `<leader>du` | n | Dap UI | `<Lua>` |
| `<leader>dw` | n | Widgets | `<Lua>` |
| `<leader>e` | n | Explorer Snacks (root dir) | ` fe` |
| `<leader>fB` | n | Buffers (all) | `<Lua>` |
| `<leader>fE` | n | Explorer Snacks (cwd) | `<Lua>` |
| `<leader>fF` | n | Find Files (cwd) | `<Lua>` |
| `<leader>fR` | n | Recent (cwd) | `<Lua>` |
| `<leader>fT` | n | Terminal (cwd) | `<Lua>` |
| `<leader>fb` | n | Buffers | `<Lua>` |
| `<leader>fc` | n | Find Config File | `<Lua>` |
| `<leader>fe` | n | Explorer Snacks (root dir) | `<Lua>` |
| `<leader>ff` | n | Find Files (Root Dir) | `<Lua>` |
| `<leader>fg` | n | Find Files (git-files) | `<Lua>` |
| `<leader>fn` | n | New File | `<Cmd>enew<CR>` |
| `<leader>fp` | n | Projects | `<Lua>` |
| `<leader>fr` | n | Recent | `<Lua>` |
| `<leader>ft` | n | Terminal (Root Dir) | `<Lua>` |
| `<leader>gB` | n | Git Browse (open) | `<Lua>` |
| `<leader>gB` | x | Git Browse (open) | `<Lua>` |
| `<leader>gD` | n | Git Diff (origin) | `<Lua>` |
| `<leader>gI` | n | GitHub Issues (all) | `<Lua>` |
| `<leader>gL` | n | Git Log (cwd) | `<Lua>` |
| `<leader>gP` | n | GitHub Pull Requests (all) | `<Lua>` |
| `<leader>gS` | n | Git Stash | `<Lua>` |
| `<leader>gY` | n | Git Browse (copy) | `<Lua>` |
| `<leader>gY` | x | Git Browse (copy) | `<Lua>` |
| `<leader>gb` | n | Git Blame Line | `<Lua>` |
| `<leader>gd` | n | Git Diff (hunks) | `<Lua>` |
| `<leader>gf` | n | Git Current File History | `<Lua>` |
| `<leader>gi` | n | GitHub Issues (open) | `<Lua>` |
| `<leader>gl` | n | Git Log | `<Lua>` |
| `<leader>gp` | n | GitHub Pull Requests (open) | `<Lua>` |
| `<leader>gs` | n | Git Status | `<Lua>` |
| `<leader>l` | n | Lazy | `<Cmd>Lazy<CR>` |
| `<leader>n` | n | Notification History | `<Lua>` |
| `<leader>qS` | n | Select Session | `<Lua>` |
| `<leader>qd` | n | Don't Save Current Session | `<Lua>` |
| `<leader>ql` | n | Restore Last Session | `<Lua>` |
| `<leader>qq` | n | Quit All | `<Cmd>qa<CR>` |
| `<leader>qs` | n | Restore Session | `<Lua>` |
| `<leader>s"` | n | Registers | `<Lua>` |
| `<leader>s/` | n | Search History | `<Lua>` |
| `<leader>sB` | n | Grep Open Buffers | `<Lua>` |
| `<leader>sC` | n | Commands | `<Lua>` |
| `<leader>sD` | n | Buffer Diagnostics | `<Lua>` |
| `<leader>sG` | n | Grep (cwd) | `<Lua>` |
| `<leader>sH` | n | Highlights | `<Lua>` |
| `<leader>sM` | n | Man Pages | `<Lua>` |
| `<leader>sR` | n | Resume | `<Lua>` |
| `<leader>sT` | n | Todo/Fix/Fixme | `<Lua>` |
| `<leader>sW` | n | Visual selection or word (cwd) | `<Lua>` |
| `<leader>sW` | x | Visual selection or word (cwd) | `<Lua>` |
| `<leader>sa` | n | Autocmds | `<Lua>` |
| `<leader>sb` | n | Buffer Lines | `<Lua>` |
| `<leader>sc` | n | Command History | `<Lua>` |
| `<leader>sd` | n | Diagnostics | `<Lua>` |
| `<leader>sg` | n | Grep (Root Dir) | `<Lua>` |
| `<leader>sh` | n | Help Pages | `<Lua>` |
| `<leader>si` | n | Icons | `<Lua>` |
| `<leader>sj` | n | Jumps | `<Lua>` |
| `<leader>sk` | n | Keymaps | `<Lua>` |
| `<leader>sl` | n | Location List | `<Lua>` |
| `<leader>sm` | n | Marks | `<Lua>` |
| `<leader>sn` | n | +noice | `` |
| `<leader>sna` | n | Noice All | `<Lua>` |
| `<leader>snd` | n | Dismiss All | `<Lua>` |
| `<leader>snh` | n | Noice History | `<Lua>` |
| `<leader>snl` | n | Noice Last Message | `<Lua>` |
| `<leader>snt` | n | Noice Picker (Telescope/FzfLua) | `<Lua>` |
| `<leader>sp` | n | Search for Plugin Spec | `<Lua>` |
| `<leader>sq` | n | Quickfix List | `<Lua>` |
| `<leader>sr` | n | Search and Replace | `<Lua>` |
| `<leader>sr` | x | Search and Replace | `<Lua>` |
| `<leader>st` | n | Todo | `<Lua>` |
| `<leader>su` | n | Undotree | `<Lua>` |
| `<leader>sw` | n | Visual selection or word (Root Dir) | `<Lua>` |
| `<leader>sw` | x | Visual selection or word (Root Dir) | `<Lua>` |
| `<leader>uA` | n | Toggle Tabline | `<Lua>` |
| `<leader>uC` | n | Colorschemes | `<Lua>` |
| `<leader>uD` | n | Toggle Dimming | `<Lua>` |
| `<leader>uF` | n | Toggle Auto Format (Buffer) | `<Lua>` |
| `<leader>uG` | n | Toggle Git Signs | `<Lua>` |
| `<leader>uI` | n | Inspect Tree | `<Lua>` |
| `<leader>uL` | n | Toggle Relative Number | `<Lua>` |
| `<leader>uS` | n | Toggle Smooth Scroll | `<Lua>` |
| `<leader>uT` | n | Toggle Treesitter Highlight | `<Lua>` |
| `<leader>uZ` | n | Toggle Zoom Mode | `<Lua>` |
| `<leader>ua` | n | Toggle Mini Animate | `<Lua>` |
| `<leader>ub` | n | Toggle Dark Background | `<Lua>` |
| `<leader>uc` | n | Toggle Conceal Level | `<Lua>` |
| `<leader>ud` | n | Toggle Diagnostics | `<Lua>` |
| `<leader>uf` | n | Toggle Auto Format (Global) | `<Lua>` |
| `<leader>ug` | n | Toggle Indent Guides | `<Lua>` |
| `<leader>uh` | n | Toggle Inlay Hints | `<Lua>` |
| `<leader>ui` | n | Inspect Pos | `<Lua>` |
| `<leader>ul` | n | Toggle Line Numbers | `<Lua>` |
| `<leader>un` | n | Dismiss All Notifications | `<Lua>` |
| `<leader>up` | n | Toggle Mini Pairs | `<Lua>` |
| `<leader>ur` | n | Redraw / Clear hlsearch / Diff Update | `<Cmd>nohlsearch\|diffupdate\|normal! <C-L><CR>` |
| `<leader>us` | n | Toggle Spelling | `<Lua>` |
| `<leader>ut` | n | Toggle Treesitter Context | `<Lua>` |
| `<leader>uw` | n | Toggle Wrap | `<Lua>` |
| `<leader>uz` | n | Toggle Zen Mode | `<Lua>` |
| `<leader>wd` | n | Delete Window | `<C-W>c` |
| `<leader>wm` | n | Toggle Zoom Mode | `<Lua>` |
| `<leader>xL` | n | Location List (Trouble) | `<Cmd>Trouble loclist toggle<CR>` |
| `<leader>xQ` | n | Quickfix List (Trouble) | `<Cmd>Trouble qflist toggle<CR>` |
| `<leader>xT` | n | Todo/Fix/Fixme (Trouble) | `<Cmd>Trouble todo toggle filter = {tag = {TODO,FIX,FIXME}}<CR>` |
| `<leader>xX` | n | Buffer Diagnostics (Trouble) | `<Cmd>Trouble diagnostics toggle filter.buf=0<CR>` |
| `<leader>xl` | n | Location List | `<Lua>` |
| `<leader>xq` | n | Quickfix List | `<Lua>` |
| `<leader>xt` | n | Todo (Trouble) | `<Cmd>Trouble todo toggle<CR>` |
| `<leader>xx` | n | Diagnostics (Trouble) | `<Cmd>Trouble diagnostics toggle<CR>` |
| `<leader>\|` | n | Split Window Right | `<C-W>v` |
| `"` | c | Closeopen action for '""' pair | `v:lua.MiniPairs.closeopen('""', "^[^\\]")` |
| `"` | i | Closeopen action for '""' pair | `v:lua.MiniPairs.closeopen('""', "^[^\\]")` |
| `#` | x | :help v_#-default | `<Lua>` |
| `%` | n |  | `<Plug>(MatchitNormalForward)` |
| `%` | o |  | `<Plug>(MatchitOperationForward)` |
| `%` | x |  | `<Plug>(MatchitVisualForward)` |
| `&` | n | :help &-default | `:&&<CR>` |
| `'` | c | Closeopen action for "''" pair | `v:lua.MiniPairs.closeopen("''", "^[^%a\\]")` |
| `'` | i | Closeopen action for "''" pair | `v:lua.MiniPairs.closeopen("''", "^[^%a\\]")` |
| `(` | c | Open action for "()" pair | `v:lua.MiniPairs.open("()", "^[^\\]")` |
| `(` | i | Open action for "()" pair | `v:lua.MiniPairs.open("()", "^[^\\]")` |
| `)` | c | Close action for "()" pair | `v:lua.MiniPairs.close("()", "^[^\\]")` |
| `)` | i | Close action for "()" pair | `v:lua.MiniPairs.close("()", "^[^\\]")` |
| `*` | x | :help v_star-default | `<Lua>` |
| `,` | i |  | `,<C-G>u` |
| `,` | n |  | `<Lua>` |
| `,` | o |  | `<Lua>` |
| `,` | x |  | `<Lua>` |
| `.` | i |  | `.<C-G>u` |
| `;` | i |  | `;<C-G>u` |
| `;` | n |  | `<Lua>` |
| `;` | o |  | `<Lua>` |
| `;` | x |  | `<Lua>` |
| `<BS>` | c | MiniPairs <BS> | `v:lua.MiniPairs.bs()` |
| `<BS>` | i | MiniPairs <BS> | `v:lua.MiniPairs.bs()` |
| `<C-/>` | n | Terminal (Root Dir) | `<Lua>` |
| `<C-/>` | t | Terminal (Root Dir) | `<Lua>` |
| `<C-B>` | i | Scroll Backward | `<Lua>` |
| `<C-B>` | n | Scroll Backward | `<Lua>` |
| `<C-B>` | s | Scroll Backward | `<Lua>` |
| `<C-Down>` | n | Decrease Window Height | `<Cmd>resize -2<CR>` |
| `<C-F>` | i | Scroll Forward | `<Lua>` |
| `<C-F>` | n | Scroll Forward | `<Lua>` |
| `<C-F>` | s | Scroll Forward | `<Lua>` |
| `<C-H>` | n | Go to Left Window | `<C-W>h` |
| `<C-J>` | n | Go to Lower Window | `<C-W>j` |
| `<C-K>` | n | Go to Upper Window | `<C-W>k` |
| `<C-L>` | n | Go to Right Window | `<C-W>l` |
| `<C-Left>` | n | Decrease Window Width | `<Cmd>vertical resize -2<CR>` |
| `<C-Right>` | n | Increase Window Width | `<Cmd>vertical resize +2<CR>` |
| `<C-S>` | c | Toggle Flash Search | `<Lua>` |
| `<C-S>` | i | Save File | `<Cmd>w<CR><Esc>` |
| `<C-S>` | n | Save File | `<Cmd>w<CR><Esc>` |
| `<C-S>` | s | Save File | `<Cmd>w<CR><Esc>` |
| `<C-S>` | x | Save File | `<Cmd>w<CR><Esc>` |
| `<C-Space>` | n | Treesitter Incremental Selection | `<Lua>` |
| `<C-Space>` | o | Treesitter Incremental Selection | `<Lua>` |
| `<C-Space>` | x | Treesitter Incremental Selection | `<Lua>` |
| `<C-U>` | i | :help i_CTRL-U-default | `<C-G>u<C-U>` |
| `<C-Up>` | n | Increase Window Height | `<Cmd>resize +2<CR>` |
| `<C-W>` | i | :help i_CTRL-W-default | `<C-G>u<C-W>` |
| `<C-W> ` | n | Window Hydra Mode (which-key) | `<Lua>` |
| `<C-W><C-D>` | n | Show diagnostics under the cursor | `<C-W>d` |
| `<C-W>d` | n | Show diagnostics under the cursor | `<Lua>` |
| `<C-_>` | n | which_key_ignore | `<Lua>` |
| `<C-_>` | t | which_key_ignore | `<Lua>` |
| `<CR>` | i | MiniPairs <CR> | `v:lua.MiniPairs.cr()` |
| `<Down>` | n | Down | `v:count == 0 ? 'gj' : 'j'` |
| `<Down>` | x | Down | `v:count == 0 ? 'gj' : 'j'` |
| `<Esc>` | i | Escape and Clear hlsearch | `<Lua>` |
| `<Esc>` | n | Escape and Clear hlsearch | `<Lua>` |
| `<Esc>` | s | Escape and Clear hlsearch | `<Lua>` |
| `<M-j>` | i | Move Down | `<Esc><Cmd>m .+1<CR>==gi` |
| `<M-j>` | n | Move Down | `<Cmd>execute 'move .+' . v:count1<CR>==` |
| `<M-j>` | s | Move Down | `:<C-U>execute "'<lt>,'>move '>+" . v:count1<CR>gv=gv` |
| `<M-j>` | x | Move Down | `:<C-U>execute "'<lt>,'>move '>+" . v:count1<CR>gv=gv` |
| `<M-k>` | i | Move Up | `<Esc><Cmd>m .-2<CR>==gi` |
| `<M-k>` | n | Move Up | `<Cmd>execute 'move .-' . (v:count1 + 1)<CR>==` |
| `<M-k>` | s | Move Up | `:<C-U>execute "'<lt>,'>move '<lt>-" . (v:count1 + 1)<CR>gv=gv` |
| `<M-k>` | x | Move Up | `:<C-U>execute "'<lt>,'>move '<lt>-" . (v:count1 + 1)<CR>gv=gv` |
| `<Plug>(MatchitNormalBackward)` | n |  | `:<C-U>call matchit#Match_wrapper('',0,'n')<CR>` |
| `<Plug>(MatchitNormalForward)` | n |  | `:<C-U>call matchit#Match_wrapper('',1,'n')<CR>` |
| `<Plug>(MatchitNormalMultiBackward)` | n |  | `:<C-U>call matchit#MultiMatch("bW", "n")<CR>` |
| `<Plug>(MatchitNormalMultiForward)` | n |  | `:<C-U>call matchit#MultiMatch("W",  "n")<CR>` |
| `<Plug>(MatchitOperationBackward)` | o |  | `:<C-U>call matchit#Match_wrapper('',0,'o')<CR>` |
| `<Plug>(MatchitOperationForward)` | o |  | `:<C-U>call matchit#Match_wrapper('',1,'o')<CR>` |
| `<Plug>(MatchitOperationMultiBackward)` | o |  | `:<C-U>call matchit#MultiMatch("bW", "o")<CR>` |
| `<Plug>(MatchitOperationMultiForward)` | o |  | `:<C-U>call matchit#MultiMatch("W",  "o")<CR>` |
| `<Plug>(MatchitVisualBackward)` | x |  | `:<C-U>call matchit#Match_wrapper('',0,'v')<CR>m'gv``` |
| `<Plug>(MatchitVisualForward)` | x |  | `:<C-U>call matchit#Match_wrapper('',1,'v')<CR>:if col("''") != col("$") \| exe ":normal! m'" \| endif<CR>gv``` |
| `<Plug>(MatchitVisualMultiBackward)` | x |  | `:<C-U>call matchit#MultiMatch("bW", "n")<CR>m'gv``` |
| `<Plug>(MatchitVisualMultiForward)` | x |  | `:<C-U>call matchit#MultiMatch("W",  "n")<CR>m'gv``` |
| `<Plug>(MatchitVisualTextObject)` | x |  | `<Plug>(MatchitVisualMultiBackward)o<Plug>(MatchitVisualMultiForward)` |
| `<S-CR>` | c | Redirect Cmdline | `<Lua>` |
| `<S-Tab>` | i | vim.snippet.jump if active, otherwise <S-Tab> | `<Lua>` |
| `<S-Tab>` | s | vim.snippet.jump if active, otherwise <S-Tab> | `<Lua>` |
| `<ScrollWheelDown>` | i |  | `<Lua>` |
| `<ScrollWheelDown>` | n |  | `<Lua>` |
| `<ScrollWheelDown>` | o |  | `<Lua>` |
| `<ScrollWheelDown>` | s |  | `<Lua>` |
| `<ScrollWheelDown>` | x |  | `<Lua>` |
| `<ScrollWheelUp>` | i |  | `<Lua>` |
| `<ScrollWheelUp>` | n |  | `<Lua>` |
| `<ScrollWheelUp>` | o |  | `<Lua>` |
| `<ScrollWheelUp>` | s |  | `<Lua>` |
| `<ScrollWheelUp>` | x |  | `<Lua>` |
| `<Tab>` | i | vim.snippet.jump if active, otherwise <Tab> | `<Lua>` |
| `<Tab>` | s | vim.snippet.jump if active, otherwise <Tab> | `<Lua>` |
| `<Up>` | n | Up | `v:count == 0 ? 'gk' : 'k'` |
| `<Up>` | x | Up | `v:count == 0 ? 'gk' : 'k'` |
| `<lt>` | x |  | `<lt>gv` |
| `>` | x |  | `>gv` |
| `@` | x | :help v_@-default | `mode() ==# 'V' ? ':normal! @'.getcharstr().'<CR>' : '@'` |
| `F` | n |  | `<Lua>` |
| `F` | o |  | `<Lua>` |
| `F` | x |  | `<Lua>` |
| `H` | n | Prev Buffer | `<Cmd>BufferLineCyclePrev<CR>` |
| `L` | n | Next Buffer | `<Cmd>BufferLineCycleNext<CR>` |
| `N` | n | Prev Search Result | `'nN'[v:searchforward].'zv'` |
| `N` | o | Prev Search Result | `'nN'[v:searchforward]` |
| `N` | x | Prev Search Result | `'nN'[v:searchforward]` |
| `Q` | x | :help v_Q-default | `mode() ==# 'V' ? ':normal! @<C-R>=reg_recorded()<CR><CR>' : 'Q'` |
| `R` | o | Treesitter Search | `<Lua>` |
| `R` | x | Treesitter Search | `<Lua>` |
| `S` | n | Flash Treesitter | `<Lua>` |
| `S` | o | Flash Treesitter | `<Lua>` |
| `S` | x | Flash Treesitter | `<Lua>` |
| `T` | n |  | `<Lua>` |
| `T` | o |  | `<Lua>` |
| `T` | x |  | `<Lua>` |
| `Y` | n | :help Y-default | `y$` |
| `[` | c | Open action for "[]" pair | `v:lua.MiniPairs.open("[]", "^[^\\]")` |
| `[` | i | Open action for "[]" pair | `v:lua.MiniPairs.open("[]", "^[^\\]")` |
| `[ ` | n | Add empty line above cursor | `<Lua>` |
| `[%` | n |  | `<Plug>(MatchitNormalMultiBackward)` |
| `[%` | o |  | `<Plug>(MatchitOperationMultiBackward)` |
| `[%` | x |  | `<Plug>(MatchitVisualMultiBackward)` |
| `[<C-L>` | n | :lpfile | `<Lua>` |
| `[<C-Q>` | n | :cpfile | `<Lua>` |
| `[<C-T>` | n | :ptprevious | `<Lua>` |
| `[A` | n | :rewind | `<Lua>` |
| `[B` | n | Move buffer prev | `<Cmd>BufferLineMovePrev<CR>` |
| `[D` | n | Jump to the first diagnostic in the current buffer | `<Lua>` |
| `[L` | n | :lrewind | `<Lua>` |
| `[N` | x | Select previous sibling node | `<Lua>` |
| `[Q` | n | :crewind | `<Lua>` |
| `[T` | n | :trewind | `<Lua>` |
| `[a` | n | :previous | `<Lua>` |
| `[b` | n | Prev Buffer | `<Cmd>BufferLineCyclePrev<CR>` |
| `[d` | n | Prev Diagnostic | `<Lua>` |
| `[e` | n | Prev Error | `<Lua>` |
| `[l` | n | :lprevious | `<Lua>` |
| `[n` | x | Select previous node | `<Lua>` |
| `[q` | n | Previous Trouble/Quickfix Item | `<Lua>` |
| `[t` | n | Previous Todo Comment | `<Lua>` |
| `[w` | n | Prev Warning | `<Lua>` |
| `]` | c | Close action for "[]" pair | `v:lua.MiniPairs.close("[]", "^[^\\]")` |
| `]` | i | Close action for "[]" pair | `v:lua.MiniPairs.close("[]", "^[^\\]")` |
| `] ` | n | Add empty line below cursor | `<Lua>` |
| `]%` | n |  | `<Plug>(MatchitNormalMultiForward)` |
| `]%` | o |  | `<Plug>(MatchitOperationMultiForward)` |
| `]%` | x |  | `<Plug>(MatchitVisualMultiForward)` |
| `]<C-L>` | n | :lnfile | `<Lua>` |
| `]<C-Q>` | n | :cnfile | `<Lua>` |
| `]<C-T>` | n | :ptnext | `<Lua>` |
| `]A` | n | :last | `<Lua>` |
| `]B` | n | Move buffer next | `<Cmd>BufferLineMoveNext<CR>` |
| `]D` | n | Jump to the last diagnostic in the current buffer | `<Lua>` |
| `]L` | n | :llast | `<Lua>` |
| `]N` | x | Select next sibling node | `<Lua>` |
| `]Q` | n | :clast | `<Lua>` |
| `]T` | n | :tlast | `<Lua>` |
| `]a` | n | :next | `<Lua>` |
| `]b` | n | Next Buffer | `<Cmd>BufferLineCycleNext<CR>` |
| `]d` | n | Next Diagnostic | `<Lua>` |
| `]e` | n | Next Error | `<Lua>` |
| `]l` | n | :lnext | `<Lua>` |
| `]n` | x | Select next node | `<Lua>` |
| `]q` | n | Next Trouble/Quickfix Item | `<Lua>` |
| `]t` | n | Next Todo Comment | `<Lua>` |
| `]w` | n | Next Warning | `<Lua>` |
| ``` | c | Closeopen action for "``" pair | `v:lua.MiniPairs.closeopen("``", "^[^\\]")` |
| ``` | i | Closeopen action for "``" pair | `v:lua.MiniPairs.closeopen("``", "^[^\\]")` |
| `a` | o | Around textobject | `<Lua>` |
| `a` | x | Around textobject | `<Lua>` |
| `a%` | x |  | `<Plug>(MatchitVisualTextObject)` |
| `al` | o | Around last textobject | `<Lua>` |
| `al` | x | Around last textobject | `<Lua>` |
| `an` | o | Around next textobject | `<Lua>` |
| `an` | x | Around next textobject | `<Lua>` |
| `f` | n |  | `<Lua>` |
| `f` | o |  | `<Lua>` |
| `f` | x |  | `<Lua>` |
| `g%` | n |  | `<Plug>(MatchitNormalBackward)` |
| `g%` | o |  | `<Plug>(MatchitOperationBackward)` |
| `g%` | x |  | `<Plug>(MatchitVisualBackward)` |
| `gO` | n | vim.lsp.buf.document_symbol() | `<Lua>` |
| `g[` | n | Move to left "around" | `<Lua>` |
| `g[` | o | Move to left "around" | `<Lua>` |
| `g[` | x | Move to left "around" | `<Lua>` |
| `g]` | n | Move to right "around" | `<Lua>` |
| `g]` | o | Move to right "around" | `<Lua>` |
| `g]` | x | Move to right "around" | `<Lua>` |
| `gc` | n | Toggle comment | `<Lua>` |
| `gc` | o | Comment textobject | `<Lua>` |
| `gc` | x | Toggle comment | `<Lua>` |
| `gcO` | n | Add Comment Above | `O<Esc>Vcx<Esc><Cmd>normal gcc<CR>fxa<BS>` |
| `gcc` | n | Toggle comment line | `<Lua>` |
| `gco` | n | Add Comment Below | `o<Esc>Vcx<Esc><Cmd>normal gcc<CR>fxa<BS>` |
| `gra` | n | vim.lsp.buf.code_action() | `<Lua>` |
| `gra` | x | vim.lsp.buf.code_action() | `<Lua>` |
| `gri` | n | vim.lsp.buf.implementation() | `<Lua>` |
| `grn` | n | vim.lsp.buf.rename() | `<Lua>` |
| `grr` | n | vim.lsp.buf.references() | `<Lua>` |
| `grt` | n | vim.lsp.buf.type_definition() | `<Lua>` |
| `grx` | n | vim.lsp.codelens.run() | `<Lua>` |
| `gsF` | n | Find left surrounding | `<Lua>` |
| `gsF` | o | Find left surrounding | `<Lua>` |
| `gsF` | x | Find left surrounding | `<Lua>` |
| `gsFl` | n | Find previous left surrounding | `<Lua>` |
| `gsFl` | o | Find previous left surrounding | `<Lua>` |
| `gsFl` | x | Find previous left surrounding | `<Lua>` |
| `gsFn` | n | Find next left surrounding | `<Lua>` |
| `gsFn` | o | Find next left surrounding | `<Lua>` |
| `gsFn` | x | Find next left surrounding | `<Lua>` |
| `gsa` | n | Add surrounding | `<Lua>` |
| `gsa` | x | Add surrounding to selection | `:<C-U>lua MiniSurround.add("visual")<CR>` |
| `gsd` | n | Delete surrounding | `<Lua>` |
| `gsdl` | n | Delete previous surrounding | `<Lua>` |
| `gsdn` | n | Delete next surrounding | `<Lua>` |
| `gsf` | n | Find right surrounding | `<Lua>` |
| `gsf` | o | Find right surrounding | `<Lua>` |
| `gsf` | x | Find right surrounding | `<Lua>` |
| `gsfl` | n | Find previous right surrounding | `<Lua>` |
| `gsfl` | o | Find previous right surrounding | `<Lua>` |
| `gsfl` | x | Find previous right surrounding | `<Lua>` |
| `gsfn` | n | Find next right surrounding | `<Lua>` |
| `gsfn` | o | Find next right surrounding | `<Lua>` |
| `gsfn` | x | Find next right surrounding | `<Lua>` |
| `gsh` | n | Highlight surrounding | `<Lua>` |
| `gshl` | n | Highlight previous surrounding | `<Lua>` |
| `gshn` | n | Highlight next surrounding | `<Lua>` |
| `gsr` | n | Replace surrounding | `<Lua>` |
| `gsrl` | n | Replace previous surrounding | `<Lua>` |
| `gsrn` | n | Replace next surrounding | `<Lua>` |
| `gx` | n | Opens filepath or URI under cursor with the system handler (file explorer, web browser, …) | `<Lua>` |
| `gx` | x | Opens filepath or URI under cursor with the system handler (file explorer, web browser, …) | `<Lua>` |
| `i` | o | Inside textobject | `<Lua>` |
| `i` | x | Inside textobject | `<Lua>` |
| `il` | o | Inside last textobject | `<Lua>` |
| `il` | x | Inside last textobject | `<Lua>` |
| `in` | o | Inside next textobject | `<Lua>` |
| `in` | x | Inside next textobject | `<Lua>` |
| `j` | n | Down | `v:count == 0 ? 'gj' : 'j'` |
| `j` | x | Down | `v:count == 0 ? 'gj' : 'j'` |
| `k` | n | Up | `v:count == 0 ? 'gk' : 'k'` |
| `k` | x | Up | `v:count == 0 ? 'gk' : 'k'` |
| `n` | n | Next Search Result | `'Nn'[v:searchforward].'zv'` |
| `n` | o | Next Search Result | `'Nn'[v:searchforward]` |
| `n` | x | Next Search Result | `'Nn'[v:searchforward]` |
| `r` | o | Remote Flash | `<Lua>` |
| `s` | n | Flash | `<Lua>` |
| `s` | o | Flash | `<Lua>` |
| `s` | x | Flash | `<Lua>` |
| `t` | n |  | `<Lua>` |
| `t` | o |  | `<Lua>` |
| `t` | x |  | `<Lua>` |
| `{` | c | Open action for "{}" pair | `v:lua.MiniPairs.open("{}", "^[^\\]")` |
| `{` | i | Open action for "{}" pair | `v:lua.MiniPairs.open("{}", "^[^\\]")` |
| `}` | c | Close action for "{}" pair | `v:lua.MiniPairs.close("{}", "^[^\\]")` |
| `}` | i | Close action for "{}" pair | `v:lua.MiniPairs.close("{}", "^[^\\]")` |

## 三、Neovim 原生快捷键基础

> 以下为 Vim/Neovim 内置键，本配置基本未改动。被 LazyVim 覆盖的会单独注明（如 `K`、`gd`、`H`、`L` 等，以第二、三章为准）。

### 3.1 模式切换

| 键 | 作用 |
| --- | --- |
| `i` / `a` | 光标前 / 后插入 |
| `I` / `A` | 行首 / 行尾插入 |
| `o` / `O` | 下方 / 上方新行插入 |
| `v` / `V` / `<C-v>` | 字符 / 行 / 块可视 |
| `R` | 替换模式 |
| `<Esc>` 或 `<C-[>` | 回到普通模式 |
| `:` | 命令行模式 |

### 3.2 移动

| 键 | 作用 |
| --- | --- |
| `h` `j` `k` `l` | 左 / 下 / 上 / 右 |
| `w` / `b` / `e` | 下一个词首 / 词首 / 词尾 |
| `W` / `B` / `E` | 同上（以空白分隔） |
| `ge` / `gE` | 上一个词尾 |
| `gj` / `gk` | 下一 / 上一屏幕行（长行折行时用） |
| `0` / `^` / `$` | 行首 / 首个非空字符 / 行尾 |
| `g_` | 行尾最后一个非空字符 |
| `gg` / `G` / `{n}G` | 文件首 / 文件尾 / 第 n 行 |
| `{n}j` / `{n}k` | 向下 / 向上 n 行 |
| `f{字符}` / `F{字符}` | 行内向右 / 向左跳到字符 |
| `t{字符}` / `T{字符}` | 跳到字符前 |
| `;` / `,` | 重复 / 反向重复 f、t |
| `\|` / `{n}\|` | 第 1 列 / 第 n 列 |
| `H` / `M` / `L` | 屏幕顶 / 中 / 底（LazyVim 改 H/L 为切换缓冲区） |
| `{` / `}` | 上一 / 下一段 |
| `(` / `)` | 上一 / 下一句 |
| `%` | 跳到匹配的括号 |
| `<C-d>` / `<C-u>` | 向下 / 向上翻半屏 |
| `<C-f>` / `<C-b>` | 向下 / 向上翻整屏 |
| `<C-e>` / `<C-y>` | 向下 / 向上滚动一行 |
| `zz` / `zt` / `zb` | 当前行居中 / 置顶 / 置底 |
| `<C-o>` / `<C-i>` | 跳转历史后退 / 前进 |
| `g;` / `g,` | 上一 / 下一次修改位置 |
| `''` 或 `` `` `` | 回到上次跳转位置 |
| `` `. `` | 回到上次修改位置 |
| `gi` | 回到上次插入的位置并进入插入模式 |

### 3.3 编辑 / 删除 / 复制

| 键 | 作用 |
| --- | --- |
| `x` / `X` | 删除光标处 / 前一个字符 |
| `r{字符}` | 替换单个字符 |
| `s` / `S` | 删除字符 / 整行后插入 |
| `d{动作}` | 删除（如 `dw` `d$` `d}`） |
| `dd` / `D` | 删除整行 / 删到行尾 |
| `c{动作}` | 删除并进入插入（如 `ciw` `c$`） |
| `cc` / `C` | 改整行 / 改到行尾 |
| `y{动作}` / `yy` / `Y` | 复制（Neovim 的 `Y` 默认等于 `y$`） |
| `p` / `P` | 粘贴到光标后 / 前 |
| `gp` / `gP` | 粘贴并把光标移到粘贴内容之后 |
| `J` / `gJ` | 连接下一行（带 / 不带空格） |
| `>>` / `<<` / `>{动作}` | 增加 / 减少缩进 |
| `=` / `gg=G` | 按缩进规则重排（整文件用 `gg=G`） |
| `~` | 切换大小写（普通模式移动光标） |
| `g~{动作}` / `gu{动作}` / `gU{动作}` | 反转 / 转小写 / 转大写 |
| `g~~` / `guu` / `gUU` | 整行反转 / 小写 / 大写 |
| `gq{动作}` / `gqq` | 重排文本（注释常用） |
| `u` / `<C-r>` | 撤销 / 重做 |
| `.` | 重复上次修改 |
| `<C-a>` / `<C-x>` | 数字加一 / 减一 |
| `g<C-a>` / `g<C-x>` | 逐行递增 / 递减 |

### 3.4 文本对象

用法：`d` / `c` / `y` / `v` + `i`（内部）或 `a`（含分隔符）+ 对象。

| 对象 | 说明 |
| --- | --- |
| `iw` / `aw` | 词（内部 / 含空格） |
| `iW` / `aW` | WORD |
| `is` / `as` | 句 |
| `ip` / `ap` | 段 |
| `i"` / `a"` | 双引号内 / 含双引号 |
| `i'` / `a'`、`` i` `` / `` a` `` | 单引号、反引号 |
| `i(` / `a(`（同 `ib` / `ab`） | 圆括号 |
| `i[` / `a[`、`i{` / `a{`（同 `iB`） | 方括号、花括号 |
| `i<` / `a<` | 尖括号 |
| `it` / `at` | 标签（HTML/XML） |

示例：`diw` 删词，`ci"` 改引号内容，`ya}` 复制花括号块，`vip` 选中段。

### 3.5 可视模式

| 键 | 作用 |
| --- | --- |
| `o` / `O` | 切换选区另一端 / 块对角 |
| `gv` | 重选上次选区 |
| `>` / `<` | 缩进 / 反缩进 |
| `~` / `u` / `U` | 反转 / 小写 / 大写 |
| `J` / `gJ` | 连接行 |
| `r{字符}` | 替换所有选中字符 |
| `I` / `A`（块） | 块首 / 块尾插入 |
| `c` / `d` / `y` / `p` | 修改 / 删除 / 复制 / 粘贴 |
| `g<C-a>` / `g<C-x>` | 选中数字递增 / 递减 |
| `:'<,'>s/旧/新/g` | 对选区替换 |
| `:normal {命令}` | 对每行执行普通模式命令 |

### 3.6 搜索与替换

| 键 / 命令 | 作用 |
| --- | --- |
| `/文字` / `?文字` | 向下 / 向上搜索 |
| `n` / `N` | 下一个 / 上一个匹配 |
| `*` / `#` | 搜索光标下单词（向下 / 向上） |
| `g*` / `g#` | 同上（部分匹配） |
| `gn` / `gN` | 选中下一个 / 上一个匹配 |
| `:s/旧/新/` / `:s/旧/新/g` | 当前行替换 / 全部替换 |
| `:%s/旧/新/g` / `:%s/旧/新/gc` | 整文件替换（c 逐个确认） |
| `&` / `:&&` | 重复上次替换 |
| `:g/模式/命令` / `:v/模式/命令` | 对匹配 / 不匹配行执行命令 |
| `:nohlsearch` | 清除搜索高亮（本配置可用 `<leader>ur`） |
| `:set ignorecase smartcase` | 忽略大小写（有大写则区分） |

### 3.7 窗口与标签页

| 键 / 命令 | 作用 |
| --- | --- |
| `:sp` / `:vs` | 水平 / 垂直分屏 |
| `<C-w>s` / `<C-w>v` | 水平 / 垂直分屏 |
| `<C-w>n` / `<C-w>q` / `<C-w>o` | 新窗口 / 关窗 / 只留当前 |
| `<C-w>c` | 关闭当前窗口 |
| `<C-w>h/j/k/l` | 在窗口间移动 |
| `<C-w>w` / `<C-w>W` | 下一个 / 上一个窗口 |
| `<C-w>r` / `<C-w>R` | 交换窗口位置 |
| `<C-w>=` / `<C-w>_` / `<C-w>\|` | 等宽高 / 最大化高度 / 最大化宽度 |
| `<C-w>H/J/K/L` | 把窗口移到最左 / 下 / 上 / 右 |
| `:tabnew` / `:tabclose` | 新 / 关标签页 |
| `gt` / `gT` / `{n}gt` | 下一个 / 上一个 / 第 n 个标签页 |
| `g<Tab>` | 跳到上一次使用的标签页 |

### 3.8 缓冲区

| 键 / 命令 | 作用 |
| --- | --- |
| `:ls` | 列出缓冲区 |
| `:b {n}` / `:bn` / `:bp` | 切换到第 n 个 / 下一个 / 上一个 |
| `:bd` | 关闭缓冲区 |
| `<C-^>`（或 `<C-6>`） | 在最近两个缓冲区间切换 |
| `:e 文件` / `:w` / `:q` | 打开 / 保存 / 退出 |
| `:qa` / `:qa!` | 退出全部 / 强制退出 |
| `:wq` / `:x` / `ZZ` | 保存并退出 |
| `ZQ` | 不保存退出 |
| `:r 文件` | 读入文件内容 |
| `:so %` | 重新加载当前文件 |

### 3.9 标记

| 键 / 命令 | 作用 |
| --- | --- |
| `m{a-z}` | 设置本地标记 |
| `m{A-Z}` | 设置全局标记 |
| `` `a `` / `'a` | 跳到标记（精确位置 / 行首） |
| `''` / `` `` `` | 上次跳转位置 |
| `:marks` / `:delmarks a` | 查看 / 删除标记 |
| `:jumps` | 跳转历史 |

### 3.10 寄存器与宏

| 键 / 命令 | 作用 |
| --- | --- |
| `"a p` / `"ap` | 使用寄存器 a |
| `"+p` / `"*p` | 系统剪贴板（本配置默认 `unnamedplus`，直接 p 即走剪贴板） |
| `"_d` | 黑洞寄存器（删除不污染） |
| `"%p` | 当前文件名 |
| `:reg` | 查看所有寄存器 |
| `q{a-z}` … `q` | 录制宏；`q{A-Z}` 追加 |
| `@{a-z}` / `@@` | 执行宏 / 重复上次宏 |
| `@:` | 重复上次命令行 |
| `<C-r>{寄存器}`（插入/命令行） | 粘贴寄存器内容 |
| `<C-r>=`（插入） | 插入表达式计算结果 |

### 3.11 折叠

| 键 | 作用 |
| --- | --- |
| `zo` / `zc` / `za` | 打开 / 关闭 / 切换折叠 |
| `zR` / `zM` | 全部打开 / 全部关闭 |
| `zr` / `zm` | 按 foldlevel 逐级打开 / 关闭 |
| `zv` | 打开刚好显示光标行的折叠 |
| `zx` | 重算并保持当前折叠 |
| `zj` / `zk` | 下一个 / 上一个折叠 |
| `[z` / `]z` | 折叠边界跳转 |
| `zf{动作}` | 手动创建折叠（foldmethod=manual 时） |

本配置：`foldmethod=indent`、`foldlevel=99`（默认全展开），折叠外观由 nvim-ufo 接管。

### 3.12 插入模式

| 键 | 作用 |
| --- | --- |
| `<C-h>` / `<C-w>` / `<C-u>` | 删字符 / 删词 / 删到行首 |
| `<C-t>` / `<C-d>` | 增加 / 减少缩进 |
| `<C-r>{寄存器}` | 粘贴寄存器 |
| `<C-o>{命令}` | 临时执行一个普通模式命令 |
| `<C-n>` / `<C-p>` | 补全（原生关键字补全） |
| `<C-a>` / `<C-e>` / `<C-y>` | 插入上次内容 / 光标下字符 / 光标上字符 |
| `<C-v>{码}` / `<C-k>{二合字}` | 输入特殊字符 / 组合字符 |
| `<C-x>` 子模式 | 如 `<C-x><C-l>` 整行补全、`<C-x><C-f>` 文件名补全 |

### 3.13 命令行

| 键 / 命令 | 作用 |
| --- | --- |
| `:` / `q:` | 进入命令行 / 打开命令行历史窗口 |
| `/` / `q/` | 搜索 / 搜索历史窗口 |
| `<C-r>{寄存器}` | 粘贴寄存器到命令行 |
| `<C-r><C-w>` | 粘贴光标下单词 |
| `<C-u>` / `<C-w>` | 清空命令行 / 删一个词 |
| `<C-f>` | 从命令行打开命令行窗口 |
| `:history` | 命令历史 |
| `:earlier 10m` / `:later 10m` | 按时间回退 / 前进 |
| `:!命令` / `:r !命令` | 执行外部命令 / 读入其输出 |

### 3.14 帮助与其他

| 键 / 命令 | 作用 |
| --- | --- |
| `:h {主题}` | 打开帮助 |
| `:messages` | 历史消息 |
| `:checkhealth` | 健康检查 |
| `:Lazy` / `:Mason` / `:LazyExtras` | 插件管理 / 工具管理 / 扩展管理（启动页 `l` / `x`） |
| `:terminal` | 打开终端（退出终端插入：`<C-\><C-n>`） |
| `:set spell` / `]s` / `[s` | 拼写检查 / 下 / 上一个错词 |
| `<C-z>` | 挂起（Windows 终端下不可靠，一般不用） |

## 四、查看与修改键位

| 命令 | 作用 |
| --- | --- |
| `:map` / `:map!` | 普通等模式 / 插入+命令行模式的全部映射 |
| `:map <leader>` | 只看 leader 开头的映射 |
| `:verbose map x` | 查看某个键由谁定义 |
| `:map <buffer>` | 当前缓冲区的局部映射 |
| `<leader>sk` | Keymaps 选择器（可搜索） |
| `<leader>?` | 当前缓冲区键位（which-key） |
| `:h map` / `:h keymap` | 映射的帮助 |

修改方法：在 `lua/plugins/*.lua` 的插件 `opts` 里改（例如 blink 的 `keymap.preset`），或在 `lua/config/` 下用 `vim.keymap.set`。本仓库的键位说明以 README 为准。

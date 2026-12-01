# 快捷键总表

> 快照：2026-11-28，Neovim 0.12.6 + LazyVim 16.0.2，`<leader>` = 空格（LazyVim 默认）。
> 第二章的 433 条映射由运行中的 Neovim 通过 `nvim_get_keymap()` 导出，覆盖 LazyVim、插件和本仓库的全部**全局**映射。
> 第一章补充不在全局表里的**缓冲区局部**键（LSP、补全、启动页、选择器）。
> 装了新插件后，重新在 Neovim 里执行 `:map` 即可得到最新全量列表。

## 图例

- 模式：`n` 普通，`x` 可视，`s` 选择，`o` 操作符等待，`i` 插入，`t` 终端，`c` 命令行
- `<leader>` = 空格
- `<Lua>` = 由插件 Lua 回调执行；其余列是映射到的按键序列或命令
- 第二章的“说明”已由插件作者的英文描述翻译为中文

## 一、本配置的键位

### 1.1 本仓库显式配置的键

| 键 | 模式 | 作用 | 出处 |
| --- | --- | --- | --- |
| `<leader>e` | n | 文件浏览器（项目根目录） | LazyVim snacks explorer |
| `<leader>E` | n | 文件浏览器（当前文件目录，yazi 浮窗） | yazi.nvim |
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

**yazi 浮窗（`<leader>E`，yazi.nvim 默认键）**

| 键 | 作用 |
| --- | --- |
| `<Enter>` / `q` | 打开选中文件 / 关闭 yazi（yazi 自身键位） |
| `<F1>` | 显示 yazi.nvim 帮助 |
| `<C-v>` / `<C-x>` | 垂直 / 水平分屏打开 |
| `<C-t>` | 新标签页打开 |
| `<C-q>` | 选中文件送入快速修复列表 |
| `<C-s>` | 在 yazi 当前目录搜索（snacks picker） |
| `<C-g>` | 在 yazi 当前目录搜索替换（grug-far） |
| `<C-y>` | 复制选中文件的相对路径 |
| `<Tab>` | 跳到 Neovim 已打开的缓冲区 |
| `<C-\>` | 把 Neovim 工作目录切到 yazi 当前目录 |
| `<C-o>` | 选择窗口打开 |

## 二、全部已生效映射（自动导出，共 433 条）

按按键字典序排列。说明已翻译为中文；`:help` 开头的原生默认映射保留原文。

| 键 | 模式 | 说明 | 映射到 |
| --- | --- | --- | --- |
| `<leader> ` | n | 查找文件（项目根） | `<Lua>` |
| `<leader>,` | n | 缓冲区列表 | `<Lua>` |
| `<leader>-` | n | 在下方分屏 | `<C-W>s` |
| `<leader>.` | n | 开关草稿缓冲区 | `<Lua>` |
| `<leader>/` | n | 全文搜索（项目根） | `<Lua>` |
| `<leader>:` | n | 命令历史 | `<Lua>` |
| `<leader><Tab><Tab>` | n | 新建标签页 | `<Cmd>tabnew<CR>` |
| `<leader><Tab>[` | n | 上一个标签页 | `<Cmd>tabprevious<CR>` |
| `<leader><Tab>]` | n | 下一个标签页 | `<Cmd>tabnext<CR>` |
| `<leader><Tab>d` | n | 关闭标签页 | `<Cmd>tabclose<CR>` |
| `<leader><Tab>f` | n | 第一个标签页 | `<Cmd>tabfirst<CR>` |
| `<leader><Tab>l` | n | 最后一个标签页 | `<Cmd>tablast<CR>` |
| `<leader><Tab>o` | n | 关闭其他标签页 | `<Cmd>tabonly<CR>` |
| `<leader>?` | n | 当前缓冲区键位（which-key） | `<Lua>` |
| `<leader>E` | n | 文件浏览器 yazi（当前文件目录） | `<Lua>` |
| `<leader>K` | n | 关键字程序（K 原义） | `<Cmd>norm! K<CR>` |
| `<leader>L` | n | LazyVim 更新日志 | `<Lua>` |
| `<leader>S` | n | 选择草稿缓冲区 | `<Lua>` |
| `<leader>`` | n | 切换到另一个缓冲区 | `<Cmd>e #<CR>` |
| `<leader>bD` | n | 删除缓冲区及窗口 | `<Cmd>:bd<CR>` |
| `<leader>bP` | n | 删除未固定的缓冲区 | `<Cmd>BufferLineGroupClose ungrouped<CR>` |
| `<leader>bb` | n | 切换到另一个缓冲区 | `<Cmd>e #<CR>` |
| `<leader>bd` | n | 删除缓冲区 | `<Lua>` |
| `<leader>bi` | n | 删除不可见缓冲区 | `<Lua>` |
| `<leader>bj` | n | 选择缓冲区 | `<Cmd>BufferLinePick<CR>` |
| `<leader>bl` | n | 删除左侧缓冲区 | `<Cmd>BufferLineCloseLeft<CR>` |
| `<leader>bo` | n | 删除其他缓冲区 | `<Lua>` |
| `<leader>bp` | n | 固定 / 取消固定缓冲区 | `<Cmd>BufferLineTogglePin<CR>` |
| `<leader>br` | n | 删除右侧缓冲区 | `<Cmd>BufferLineCloseRight<CR>` |
| `<leader>cF` | n | 格式化内嵌语言 | `<Lua>` |
| `<leader>cF` | x | 格式化内嵌语言 | `<Lua>` |
| `<leader>cS` | n | LSP 引用/定义等（Trouble） | `<Cmd>Trouble lsp toggle<CR>` |
| `<leader>cd` | n | 当前行诊断 | `<Lua>` |
| `<leader>cf` | n | 格式化 | `<Lua>` |
| `<leader>cf` | x | 格式化 | `<Lua>` |
| `<leader>cm` | n | Mason（工具管理） | `<Cmd>Mason<CR>` |
| `<leader>cs` | n | 符号列表（Trouble） | `<Cmd>Trouble symbols toggle<CR>` |
| `<leader>dB` | n | 条件断点 | `<Lua>` |
| `<leader>dC` | n | 运行到光标处 | `<Lua>` |
| `<leader>dO` | n | 单步越过 | `<Lua>` |
| `<leader>dP` | n | 暂停调试 | `<Lua>` |
| `<leader>da` | n | 带参数运行 | `<Lua>` |
| `<leader>db` | n | 切换断点 | `<Lua>` |
| `<leader>dc` | n | 运行 / 继续 | `<Lua>` |
| `<leader>de` | n | 求值 | `<Lua>` |
| `<leader>de` | x | 求值 | `<Lua>` |
| `<leader>dg` | n | 跳到指定行（不执行） | `<Lua>` |
| `<leader>di` | n | 单步进入 | `<Lua>` |
| `<leader>dj` | n | 向下 | `<Lua>` |
| `<leader>dk` | n | 向上 | `<Lua>` |
| `<leader>dl` | n | 重新运行上次调试 | `<Lua>` |
| `<leader>do` | n | 单步跳出 | `<Lua>` |
| `<leader>dph` | n | 开关性能高亮 | `<Lua>` |
| `<leader>dpp` | n | 开关性能分析 | `<Lua>` |
| `<leader>dps` | n | 性能分析草稿缓冲区 | `<Lua>` |
| `<leader>dr` | n | 开关调试 REPL | `<Lua>` |
| `<leader>ds` | n | 会话 | `<Lua>` |
| `<leader>dt` | n | 终止调试 | `<Lua>` |
| `<leader>du` | n | 调试界面 | `<Lua>` |
| `<leader>dw` | n | 组件 | `<Lua>` |
| `<leader>e` | n | 文件浏览器（项目根目录） | ` fe` |
| `<leader>fB` | n | 全部缓冲区 | `<Lua>` |
| `<leader>fE` | n | 文件浏览器（当前目录） | `<Lua>` |
| `<leader>fF` | n | 查找文件（当前目录） | `<Lua>` |
| `<leader>fR` | n | 最近文件（当前目录） | `<Lua>` |
| `<leader>fT` | n | 终端（当前目录） | `<Lua>` |
| `<leader>fb` | n | 缓冲区列表 | `<Lua>` |
| `<leader>fc` | n | 查找配置文件 | `<Lua>` |
| `<leader>fe` | n | 文件浏览器（项目根目录） | `<Lua>` |
| `<leader>ff` | n | 查找文件（项目根） | `<Lua>` |
| `<leader>fg` | n | 查找文件（git 文件） | `<Lua>` |
| `<leader>fn` | n | 新建文件 | `<Cmd>enew<CR>` |
| `<leader>fp` | n | 项目历史 | `<Lua>` |
| `<leader>fr` | n | 最近文件 | `<Lua>` |
| `<leader>ft` | n | 终端（项目根） | `<Lua>` |
| `<leader>gB` | n | 打开 Git 链接 | `<Lua>` |
| `<leader>gB` | x | 打开 Git 链接 | `<Lua>` |
| `<leader>gD` | n | Git 差异（与远端） | `<Lua>` |
| `<leader>gI` | n | GitHub 议题（全部） | `<Lua>` |
| `<leader>gL` | n | Git 日志（当前目录） | `<Lua>` |
| `<leader>gP` | n | GitHub 拉取请求（全部） | `<Lua>` |
| `<leader>gS` | n | Git Stash | `<Lua>` |
| `<leader>gY` | n | 复制 Git 链接 | `<Lua>` |
| `<leader>gY` | x | 复制 Git 链接 | `<Lua>` |
| `<leader>gb` | n | 行级 Git Blame | `<Lua>` |
| `<leader>gd` | n | Git 差异（代码块） | `<Lua>` |
| `<leader>gf` | n | 当前文件 Git 历史 | `<Lua>` |
| `<leader>gi` | n | GitHub 议题（打开中） | `<Lua>` |
| `<leader>gl` | n | Git 日志 | `<Lua>` |
| `<leader>gp` | n | GitHub 拉取请求（打开中） | `<Lua>` |
| `<leader>gs` | n | Git 状态 | `<Lua>` |
| `<leader>l` | n | Lazy（插件管理） | `<Cmd>Lazy<CR>` |
| `<leader>n` | n | 通知历史 | `<Lua>` |
| `<leader>qS` | n | 选择会话 | `<Lua>` |
| `<leader>qd` | n | 不保存当前会话 | `<Lua>` |
| `<leader>ql` | n | 恢复上次会话 | `<Lua>` |
| `<leader>qq` | n | 全部退出 | `<Cmd>qa<CR>` |
| `<leader>qs` | n | 恢复会话 | `<Lua>` |
| `<leader>s"` | n | 寄存器列表 | `<Lua>` |
| `<leader>s/` | n | 搜索历史 | `<Lua>` |
| `<leader>sB` | n | 在打开的缓冲区中搜索 | `<Lua>` |
| `<leader>sC` | n | 命令列表 | `<Lua>` |
| `<leader>sD` | n | 缓冲区诊断 | `<Lua>` |
| `<leader>sG` | n | 全文搜索（当前目录） | `<Lua>` |
| `<leader>sH` | n | 高亮组列表 | `<Lua>` |
| `<leader>sM` | n | man 手册 | `<Lua>` |
| `<leader>sR` | n | 继续调试 | `<Lua>` |
| `<leader>sT` | n | TODO/FIX/FIXME 列表 | `<Lua>` |
| `<leader>sW` | n | 选区或光标下单词（当前目录） | `<Lua>` |
| `<leader>sW` | x | 选区或光标下单词（当前目录） | `<Lua>` |
| `<leader>sa` | n | 自动命令 | `<Lua>` |
| `<leader>sb` | n | 缓冲区内容搜索 | `<Lua>` |
| `<leader>sc` | n | 命令历史 | `<Lua>` |
| `<leader>sd` | n | 诊断列表 | `<Lua>` |
| `<leader>sg` | n | 全文搜索（项目根） | `<Lua>` |
| `<leader>sh` | n | 帮助页 | `<Lua>` |
| `<leader>si` | n | 图标 | `<Lua>` |
| `<leader>sj` | n | 跳转列表 | `<Lua>` |
| `<leader>sk` | n | 键位列表 | `<Lua>` |
| `<leader>sl` | n | 位置列表 | `<Lua>` |
| `<leader>sm` | n | 标记列表 | `<Lua>` |
| `<leader>sn` | n | +noice | `` |
| `<leader>sna` | n | Noice 全部消息 | `<Lua>` |
| `<leader>snd` | n | 全部消除 | `<Lua>` |
| `<leader>snh` | n | Noice 历史 | `<Lua>` |
| `<leader>snl` | n | Noice 最后一条消息 | `<Lua>` |
| `<leader>snt` | n | Noice 消息选择器 | `<Lua>` |
| `<leader>sp` | n | 搜索插件配置 | `<Lua>` |
| `<leader>sq` | n | 快速修复列表 | `<Lua>` |
| `<leader>sr` | n | 搜索与替换（grug-far） | `<Lua>` |
| `<leader>sr` | x | 搜索与替换（grug-far） | `<Lua>` |
| `<leader>st` | n | TODO 列表 | `<Lua>` |
| `<leader>su` | n | 撤销树 | `<Lua>` |
| `<leader>sw` | n | 选区或光标下单词（项目根） | `<Lua>` |
| `<leader>sw` | x | 选区或光标下单词（项目根） | `<Lua>` |
| `<leader>uA` | n | 开关标签栏 | `<Lua>` |
| `<leader>uC` | n | 配色方案 | `<Lua>` |
| `<leader>uD` | n | 开关聚焦变暗 | `<Lua>` |
| `<leader>uF` | n | 开关自动格式化（缓冲区） | `<Lua>` |
| `<leader>uG` | n | 开关 Git 标记 | `<Lua>` |
| `<leader>uI` | n | 查看语法树 | `<Lua>` |
| `<leader>uL` | n | 开关相对行号 | `<Lua>` |
| `<leader>uS` | n | 开关平滑滚动 | `<Lua>` |
| `<leader>uT` | n | 开关 treesitter 高亮 | `<Lua>` |
| `<leader>uZ` | n | 开关窗口放大 | `<Lua>` |
| `<leader>ua` | n | 开关动画（mini.animate） | `<Lua>` |
| `<leader>ub` | n | 切换深色背景 | `<Lua>` |
| `<leader>uc` | n | 切换 conceal 级别 | `<Lua>` |
| `<leader>ud` | n | 开关诊断 | `<Lua>` |
| `<leader>uf` | n | 开关自动格式化（全局） | `<Lua>` |
| `<leader>ug` | n | 开关缩进线 | `<Lua>` |
| `<leader>uh` | n | 开关内联提示 | `<Lua>` |
| `<leader>ui` | n | 查看光标位置信息 | `<Lua>` |
| `<leader>ul` | n | 开关行号 | `<Lua>` |
| `<leader>un` | n | 清除全部通知 | `<Lua>` |
| `<leader>up` | n | 开关自动括号 | `<Lua>` |
| `<leader>ur` | n | 重绘 / 清除搜索高亮 / 更新 diff | `<Cmd>nohlsearch\|diffupdate\|normal! <C-L><CR>` |
| `<leader>us` | n | 开关拼写检查 | `<Lua>` |
| `<leader>ut` | n | 开关顶部上下文 | `<Lua>` |
| `<leader>uw` | n | 开关自动换行 | `<Lua>` |
| `<leader>uz` | n | 开关专注模式 | `<Lua>` |
| `<leader>wd` | n | 删除窗口 | `<C-W>c` |
| `<leader>wm` | n | 开关窗口放大 | `<Lua>` |
| `<leader>xL` | n | 位置列表（Trouble） | `<Cmd>Trouble loclist toggle<CR>` |
| `<leader>xQ` | n | 快速修复列表（Trouble） | `<Cmd>Trouble qflist toggle<CR>` |
| `<leader>xT` | n | TODO/FIX/FIXME 列表（Trouble） | `<Cmd>Trouble todo toggle filter = {tag = {TODO,FIX,FIXME}}<CR>` |
| `<leader>xX` | n | 缓冲区诊断（Trouble） | `<Cmd>Trouble diagnostics toggle filter.buf=0<CR>` |
| `<leader>xl` | n | 位置列表 | `<Lua>` |
| `<leader>xq` | n | 快速修复列表 | `<Lua>` |
| `<leader>xt` | n | TODO 列表（Trouble） | `<Cmd>Trouble todo toggle<CR>` |
| `<leader>xx` | n | 诊断列表（Trouble） | `<Cmd>Trouble diagnostics toggle<CR>` |
| `<leader>\|` | n | 在右侧分屏 | `<C-W>v` |
| `"` | c | 对 '""' 的闭合/打开操作 | `v:lua.MiniPairs.closeopen('""', "^[^\\]")` |
| `"` | i | 对 '""' 的闭合/打开操作 | `v:lua.MiniPairs.closeopen('""', "^[^\\]")` |
| `#` | x | 原生默认：反向搜索选中文本（help v_#） | `<Lua>` |
| `%` | n | 跳到匹配的括号 | `<Plug>(MatchitNormalForward)` |
| `%` | o | 跳到匹配的括号 | `<Plug>(MatchitOperationForward)` |
| `%` | x | 跳到匹配的括号 | `<Plug>(MatchitVisualForward)` |
| `&` | n | 原生默认：重复上次 :s（help &-default） | `:&&<CR>` |
| `'` | c | 对 "''" 的闭合/打开操作 | `v:lua.MiniPairs.closeopen("''", "^[^%a\\]")` |
| `'` | i | 对 "''" 的闭合/打开操作 | `v:lua.MiniPairs.closeopen("''", "^[^%a\\]")` |
| `(` | c | 对 "()" 的打开操作 | `v:lua.MiniPairs.open("()", "^[^\\]")` |
| `(` | i | 对 "()" 的打开操作 | `v:lua.MiniPairs.open("()", "^[^\\]")` |
| `)` | c | 对 "()" 的闭合操作 | `v:lua.MiniPairs.close("()", "^[^\\]")` |
| `)` | i | 对 "()" 的闭合操作 | `v:lua.MiniPairs.close("()", "^[^\\]")` |
| `*` | x | 原生默认：搜索选中文本（help v_*） | `<Lua>` |
| `,` | i | 插入撤销断点 | `,<C-G>u` |
| `,` | n | Flash 字符跳转（重复，反向） | `<Lua>` |
| `,` | o | Flash 字符跳转（重复，反向） | `<Lua>` |
| `,` | x | Flash 字符跳转（重复，反向） | `<Lua>` |
| `.` | i | 插入撤销断点 | `.<C-G>u` |
| `;` | i | 插入撤销断点 | `;<C-G>u` |
| `;` | n | Flash 字符跳转（重复） | `<Lua>` |
| `;` | o | Flash 字符跳转（重复） | `<Lua>` |
| `;` | x | Flash 字符跳转（重复） | `<Lua>` |
| `<BS>` | c | MiniPairs 退格 | `v:lua.MiniPairs.bs()` |
| `<BS>` | i | MiniPairs 退格 | `v:lua.MiniPairs.bs()` |
| `<C-/>` | n | 终端（项目根） | `<Lua>` |
| `<C-/>` | t | 终端（项目根） | `<Lua>` |
| `<C-B>` | i | 向后滚动 | `<Lua>` |
| `<C-B>` | n | 向后滚动 | `<Lua>` |
| `<C-B>` | s | 向后滚动 | `<Lua>` |
| `<C-Down>` | n | 减小窗口高度 | `<Cmd>resize -2<CR>` |
| `<C-F>` | i | 向前滚动 | `<Lua>` |
| `<C-F>` | n | 向前滚动 | `<Lua>` |
| `<C-F>` | s | 向前滚动 | `<Lua>` |
| `<C-H>` | n | 跳到左侧窗口 | `<C-W>h` |
| `<C-J>` | n | 跳到下方窗口 | `<C-W>j` |
| `<C-K>` | n | 跳到上方窗口 | `<C-W>k` |
| `<C-L>` | n | 跳到右侧窗口 | `<C-W>l` |
| `<C-Left>` | n | 减小窗口宽度 | `<Cmd>vertical resize -2<CR>` |
| `<C-Right>` | n | 增加窗口宽度 | `<Cmd>vertical resize +2<CR>` |
| `<C-S>` | c | 开关 Flash 搜索 | `<Lua>` |
| `<C-S>` | i | 保存文件 | `<Cmd>w<CR><Esc>` |
| `<C-S>` | n | 保存文件 | `<Cmd>w<CR><Esc>` |
| `<C-S>` | s | 保存文件 | `<Cmd>w<CR><Esc>` |
| `<C-S>` | x | 保存文件 | `<Cmd>w<CR><Esc>` |
| `<C-Space>` | n | treesitter 增量选择 | `<Lua>` |
| `<C-Space>` | o | treesitter 增量选择 | `<Lua>` |
| `<C-Space>` | x | treesitter 增量选择 | `<Lua>` |
| `<C-U>` | i | 原生默认：删到行首（help i_CTRL-U） | `<C-G>u<C-U>` |
| `<C-Up>` | n | 增加窗口高度 | `<Cmd>resize +2<CR>` |
| `<C-W>` | i | 原生默认：删词（help i_CTRL-W） | `<C-G>u<C-W>` |
| `<C-W> ` | n | 窗口操作模式（which-key） | `<Lua>` |
| `<C-W><C-D>` | n | 显示光标下的诊断 | `<C-W>d` |
| `<C-W>d` | n | 显示光标下的诊断 | `<Lua>` |
| `<C-_>` | n | which_key_ignore | `<Lua>` |
| `<C-_>` | t | which_key_ignore | `<Lua>` |
| `<CR>` | i | MiniPairs 回车 | `v:lua.MiniPairs.cr()` |
| `<Down>` | n | 向下 | `v:count == 0 ? 'gj' : 'j'` |
| `<Down>` | x | 向下 | `v:count == 0 ? 'gj' : 'j'` |
| `<Esc>` | i | Esc 并清除搜索高亮 | `<Lua>` |
| `<Esc>` | n | Esc 并清除搜索高亮 | `<Lua>` |
| `<Esc>` | s | Esc 并清除搜索高亮 | `<Lua>` |
| `<M-j>` | i | 下移 | `<Esc><Cmd>m .+1<CR>==gi` |
| `<M-j>` | n | 下移 | `<Cmd>execute 'move .+' . v:count1<CR>==` |
| `<M-j>` | s | 下移 | `:<C-U>execute "'<lt>,'>move '>+" . v:count1<CR>gv=gv` |
| `<M-j>` | x | 下移 | `:<C-U>execute "'<lt>,'>move '>+" . v:count1<CR>gv=gv` |
| `<M-k>` | i | 上移 | `<Esc><Cmd>m .-2<CR>==gi` |
| `<M-k>` | n | 上移 | `<Cmd>execute 'move .-' . (v:count1 + 1)<CR>==` |
| `<M-k>` | s | 上移 | `:<C-U>execute "'<lt>,'>move '<lt>-" . (v:count1 + 1)<CR>gv=gv` |
| `<M-k>` | x | 上移 | `:<C-U>execute "'<lt>,'>move '<lt>-" . (v:count1 + 1)<CR>gv=gv` |
| `<Plug>(MatchitNormalBackward)` | n | matchit 内部入口 | `:<C-U>call matchit#Match_wrapper('',0,'n')<CR>` |
| `<Plug>(MatchitNormalForward)` | n | matchit 内部入口 | `:<C-U>call matchit#Match_wrapper('',1,'n')<CR>` |
| `<Plug>(MatchitNormalMultiBackward)` | n | matchit 内部入口 | `:<C-U>call matchit#MultiMatch("bW", "n")<CR>` |
| `<Plug>(MatchitNormalMultiForward)` | n | matchit 内部入口 | `:<C-U>call matchit#MultiMatch("W",  "n")<CR>` |
| `<Plug>(MatchitOperationBackward)` | o | matchit 内部入口 | `:<C-U>call matchit#Match_wrapper('',0,'o')<CR>` |
| `<Plug>(MatchitOperationForward)` | o | matchit 内部入口 | `:<C-U>call matchit#Match_wrapper('',1,'o')<CR>` |
| `<Plug>(MatchitOperationMultiBackward)` | o | matchit 内部入口 | `:<C-U>call matchit#MultiMatch("bW", "o")<CR>` |
| `<Plug>(MatchitOperationMultiForward)` | o | matchit 内部入口 | `:<C-U>call matchit#MultiMatch("W",  "o")<CR>` |
| `<Plug>(MatchitVisualBackward)` | x | matchit 内部入口 | `:<C-U>call matchit#Match_wrapper('',0,'v')<CR>m'gv``` |
| `<Plug>(MatchitVisualForward)` | x | matchit 内部入口 | `:<C-U>call matchit#Match_wrapper('',1,'v')<CR>:if col("''") != col("$") \| exe ":normal! m'" \| endif<CR>gv``` |
| `<Plug>(MatchitVisualMultiBackward)` | x | matchit 内部入口 | `:<C-U>call matchit#MultiMatch("bW", "n")<CR>m'gv``` |
| `<Plug>(MatchitVisualMultiForward)` | x | matchit 内部入口 | `:<C-U>call matchit#MultiMatch("W",  "n")<CR>m'gv``` |
| `<Plug>(MatchitVisualTextObject)` | x | matchit 内部入口 | `<Plug>(MatchitVisualMultiBackward)o<Plug>(MatchitVisualMultiForward)` |
| `<S-CR>` | c | 命令行输出重定向 | `<Lua>` |
| `<S-Tab>` | i | 有 snippet 时跳转，否则 <S-Tab> | `<Lua>` |
| `<S-Tab>` | s | 有 snippet 时跳转，否则 <S-Tab> | `<Lua>` |
| `<ScrollWheelDown>` | i | 鼠标滚轮向下 | `<Lua>` |
| `<ScrollWheelDown>` | n | 鼠标滚轮向下 | `<Lua>` |
| `<ScrollWheelDown>` | o | 鼠标滚轮向下 | `<Lua>` |
| `<ScrollWheelDown>` | s | 鼠标滚轮向下 | `<Lua>` |
| `<ScrollWheelDown>` | x | 鼠标滚轮向下 | `<Lua>` |
| `<ScrollWheelUp>` | i | 鼠标滚轮向上 | `<Lua>` |
| `<ScrollWheelUp>` | n | 鼠标滚轮向上 | `<Lua>` |
| `<ScrollWheelUp>` | o | 鼠标滚轮向上 | `<Lua>` |
| `<ScrollWheelUp>` | s | 鼠标滚轮向上 | `<Lua>` |
| `<ScrollWheelUp>` | x | 鼠标滚轮向上 | `<Lua>` |
| `<Tab>` | i | 有 snippet 时跳转，否则 <Tab> | `<Lua>` |
| `<Tab>` | s | 有 snippet 时跳转，否则 <Tab> | `<Lua>` |
| `<Up>` | n | 向上 | `v:count == 0 ? 'gk' : 'k'` |
| `<Up>` | x | 向上 | `v:count == 0 ? 'gk' : 'k'` |
| `<lt>` | x | 缩进并保持选区 | `<lt>gv` |
| `>` | x | 缩进并保持选区 | `>gv` |
| `@` | x | 原生默认：对选中行执行寄存器宏（help v_@） | `mode() ==# 'V' ? ':normal! @'.getcharstr().'<CR>' : '@'` |
| `F` | n | Flash 字符跳转（向左） | `<Lua>` |
| `F` | o | Flash 字符跳转（向左） | `<Lua>` |
| `F` | x | Flash 字符跳转（向左） | `<Lua>` |
| `H` | n | 上一个缓冲区 | `<Cmd>BufferLineCyclePrev<CR>` |
| `L` | n | 下一个缓冲区 | `<Cmd>BufferLineCycleNext<CR>` |
| `N` | n | 上一个搜索结果 | `'nN'[v:searchforward].'zv'` |
| `N` | o | 上一个搜索结果 | `'nN'[v:searchforward]` |
| `N` | x | 上一个搜索结果 | `'nN'[v:searchforward]` |
| `Q` | x | 原生默认：替换模式（help v_Q） | `mode() ==# 'V' ? ':normal! @<C-R>=reg_recorded()<CR><CR>' : 'Q'` |
| `R` | o | treesitter 搜索 | `<Lua>` |
| `R` | x | treesitter 搜索 | `<Lua>` |
| `S` | n | Flash 按语法节点跳转 | `<Lua>` |
| `S` | o | Flash 按语法节点跳转 | `<Lua>` |
| `S` | x | Flash 按语法节点跳转 | `<Lua>` |
| `T` | n | Flash 字符跳转（向左，停在字符前） | `<Lua>` |
| `T` | o | Flash 字符跳转（向左，停在字符前） | `<Lua>` |
| `T` | x | Flash 字符跳转（向左，停在字符前） | `<Lua>` |
| `Y` | n | 原生默认：y$（help Y-default） | `y$` |
| `[` | c | 对 "[]" 的打开操作 | `v:lua.MiniPairs.open("[]", "^[^\\]")` |
| `[` | i | 对 "[]" 的打开操作 | `v:lua.MiniPairs.open("[]", "^[^\\]")` |
| `[ ` | n | 光标上方插入空行 | `<Lua>` |
| `[%` | n | 跳到不匹配的括号 | `<Plug>(MatchitNormalMultiBackward)` |
| `[%` | o | 跳到不匹配的括号 | `<Plug>(MatchitOperationMultiBackward)` |
| `[%` | x | 跳到不匹配的括号 | `<Plug>(MatchitVisualMultiBackward)` |
| `[<C-L>` | n | :lpfile | `<Lua>` |
| `[<C-Q>` | n | :cpfile | `<Lua>` |
| `[<C-T>` | n | :ptprevious | `<Lua>` |
| `[A` | n | :rewind | `<Lua>` |
| `[B` | n | 缓冲区左移 | `<Cmd>BufferLineMovePrev<CR>` |
| `[D` | n | 跳到当前缓冲区第一个诊断 | `<Lua>` |
| `[L` | n | :lrewind | `<Lua>` |
| `[N` | x | 选中上一个兄弟节点 | `<Lua>` |
| `[Q` | n | :crewind | `<Lua>` |
| `[T` | n | :trewind | `<Lua>` |
| `[a` | n | :previous | `<Lua>` |
| `[b` | n | 上一个缓冲区 | `<Cmd>BufferLineCyclePrev<CR>` |
| `[d` | n | 上一个诊断 | `<Lua>` |
| `[e` | n | 上一个错误 | `<Lua>` |
| `[l` | n | :lprevious | `<Lua>` |
| `[n` | x | 选中上一个节点 | `<Lua>` |
| `[q` | n | 上一个 Trouble/Quickfix 条目 | `<Lua>` |
| `[t` | n | 上一个 TODO 注释 | `<Lua>` |
| `[w` | n | 上一个警告 | `<Lua>` |
| `]` | c | 对 "[]" 的闭合操作 | `v:lua.MiniPairs.close("[]", "^[^\\]")` |
| `]` | i | 对 "[]" 的闭合操作 | `v:lua.MiniPairs.close("[]", "^[^\\]")` |
| `] ` | n | 光标下方插入空行 | `<Lua>` |
| `]%` | n | 跳到不匹配的括号（反向） | `<Plug>(MatchitNormalMultiForward)` |
| `]%` | o | 跳到不匹配的括号（反向） | `<Plug>(MatchitOperationMultiForward)` |
| `]%` | x | 跳到不匹配的括号（反向） | `<Plug>(MatchitVisualMultiForward)` |
| `]<C-L>` | n | :lnfile | `<Lua>` |
| `]<C-Q>` | n | :cnfile | `<Lua>` |
| `]<C-T>` | n | :ptnext | `<Lua>` |
| `]A` | n | :last | `<Lua>` |
| `]B` | n | 缓冲区右移 | `<Cmd>BufferLineMoveNext<CR>` |
| `]D` | n | 跳到当前缓冲区最后一个诊断 | `<Lua>` |
| `]L` | n | :llast | `<Lua>` |
| `]N` | x | 选中下一个兄弟节点 | `<Lua>` |
| `]Q` | n | :clast | `<Lua>` |
| `]T` | n | :tlast | `<Lua>` |
| `]a` | n | :next | `<Lua>` |
| `]b` | n | 下一个缓冲区 | `<Cmd>BufferLineCycleNext<CR>` |
| `]d` | n | 下一个诊断 | `<Lua>` |
| `]e` | n | 下一个错误 | `<Lua>` |
| `]l` | n | :lnext | `<Lua>` |
| `]n` | x | 选中下一个节点 | `<Lua>` |
| `]q` | n | 下一个 Trouble/Quickfix 条目 | `<Lua>` |
| `]t` | n | 下一个 TODO 注释 | `<Lua>` |
| `]w` | n | 下一个警告 | `<Lua>` |
| ``` | c | 对 "``" 的闭合/打开操作 | `v:lua.MiniPairs.closeopen("``", "^[^\\]")` |
| ``` | i | 对 "``" 的闭合/打开操作 | `v:lua.MiniPairs.closeopen("``", "^[^\\]")` |
| `a` | o | 选中文本对象（含边界） | `<Lua>` |
| `a` | x | 选中文本对象（含边界） | `<Lua>` |
| `a%` | x | 选中匹配的括号块 | `<Plug>(MatchitVisualTextObject)` |
| `al` | o | 选中上一个文本对象（含边界） | `<Lua>` |
| `al` | x | 选中上一个文本对象（含边界） | `<Lua>` |
| `an` | o | 选中下一个文本对象（含边界） | `<Lua>` |
| `an` | x | 选中下一个文本对象（含边界） | `<Lua>` |
| `f` | n | Flash 字符跳转（向右） | `<Lua>` |
| `f` | o | Flash 字符跳转（向右） | `<Lua>` |
| `f` | x | Flash 字符跳转（向右） | `<Lua>` |
| `g%` | n | 跳到匹配的括号（反向） | `<Plug>(MatchitNormalBackward)` |
| `g%` | o | 跳到匹配的括号（反向） | `<Plug>(MatchitOperationBackward)` |
| `g%` | x | 跳到匹配的括号（反向） | `<Plug>(MatchitVisualBackward)` |
| `gO` | n | vim.lsp.buf.document_symbol() | `<Lua>` |
| `g[` | n | 移到左侧环绕 | `<Lua>` |
| `g[` | o | 移到左侧环绕 | `<Lua>` |
| `g[` | x | 移到左侧环绕 | `<Lua>` |
| `g]` | n | 移到右侧环绕 | `<Lua>` |
| `g]` | o | 移到右侧环绕 | `<Lua>` |
| `g]` | x | 移到右侧环绕 | `<Lua>` |
| `gc` | n | 切换注释 | `<Lua>` |
| `gc` | o | 注释文本对象 | `<Lua>` |
| `gc` | x | 切换注释 | `<Lua>` |
| `gcO` | n | 在上方添加注释 | `O<Esc>Vcx<Esc><Cmd>normal gcc<CR>fxa<BS>` |
| `gcc` | n | 切换行注释 | `<Lua>` |
| `gco` | n | 在下方添加注释 | `o<Esc>Vcx<Esc><Cmd>normal gcc<CR>fxa<BS>` |
| `gra` | n | vim.lsp.buf.code_action() | `<Lua>` |
| `gra` | x | vim.lsp.buf.code_action() | `<Lua>` |
| `gri` | n | vim.lsp.buf.implementation() | `<Lua>` |
| `grn` | n | vim.lsp.buf.rename() | `<Lua>` |
| `grr` | n | vim.lsp.buf.references() | `<Lua>` |
| `grt` | n | vim.lsp.buf.type_definition() | `<Lua>` |
| `grx` | n | vim.lsp.codelens.run() | `<Lua>` |
| `gsF` | n | 查找左侧环绕 | `<Lua>` |
| `gsF` | o | 查找左侧环绕 | `<Lua>` |
| `gsF` | x | 查找左侧环绕 | `<Lua>` |
| `gsFl` | n | 查找上一个左侧环绕 | `<Lua>` |
| `gsFl` | o | 查找上一个左侧环绕 | `<Lua>` |
| `gsFl` | x | 查找上一个左侧环绕 | `<Lua>` |
| `gsFn` | n | 查找下一个左侧环绕 | `<Lua>` |
| `gsFn` | o | 查找下一个左侧环绕 | `<Lua>` |
| `gsFn` | x | 查找下一个左侧环绕 | `<Lua>` |
| `gsa` | n | 添加环绕 | `<Lua>` |
| `gsa` | x | 为选区添加环绕 | `:<C-U>lua MiniSurround.add("visual")<CR>` |
| `gsd` | n | 删除环绕 | `<Lua>` |
| `gsdl` | n | 删除上一个环绕 | `<Lua>` |
| `gsdn` | n | 删除下一个环绕 | `<Lua>` |
| `gsf` | n | 查找右侧环绕 | `<Lua>` |
| `gsf` | o | 查找右侧环绕 | `<Lua>` |
| `gsf` | x | 查找右侧环绕 | `<Lua>` |
| `gsfl` | n | 查找上一个右侧环绕 | `<Lua>` |
| `gsfl` | o | 查找上一个右侧环绕 | `<Lua>` |
| `gsfl` | x | 查找上一个右侧环绕 | `<Lua>` |
| `gsfn` | n | 查找下一个右侧环绕 | `<Lua>` |
| `gsfn` | o | 查找下一个右侧环绕 | `<Lua>` |
| `gsfn` | x | 查找下一个右侧环绕 | `<Lua>` |
| `gsh` | n | 高亮环绕 | `<Lua>` |
| `gshl` | n | 高亮上一个环绕 | `<Lua>` |
| `gshn` | n | 高亮下一个环绕 | `<Lua>` |
| `gsr` | n | 替换环绕 | `<Lua>` |
| `gsrl` | n | 替换上一个环绕 | `<Lua>` |
| `gsrn` | n | 替换下一个环绕 | `<Lua>` |
| `gx` | n | 用系统默认程序打开光标下的路径/URI | `<Lua>` |
| `gx` | x | 用系统默认程序打开光标下的路径/URI | `<Lua>` |
| `i` | o | 选中文本对象（内部） | `<Lua>` |
| `i` | x | 选中文本对象（内部） | `<Lua>` |
| `il` | o | 选中上一个文本对象（内部） | `<Lua>` |
| `il` | x | 选中上一个文本对象（内部） | `<Lua>` |
| `in` | o | 选中下一个文本对象（内部） | `<Lua>` |
| `in` | x | 选中下一个文本对象（内部） | `<Lua>` |
| `j` | n | 向下 | `v:count == 0 ? 'gj' : 'j'` |
| `j` | x | 向下 | `v:count == 0 ? 'gj' : 'j'` |
| `k` | n | 向上 | `v:count == 0 ? 'gk' : 'k'` |
| `k` | x | 向上 | `v:count == 0 ? 'gk' : 'k'` |
| `n` | n | 下一个搜索结果 | `'Nn'[v:searchforward].'zv'` |
| `n` | o | 下一个搜索结果 | `'Nn'[v:searchforward]` |
| `n` | x | 下一个搜索结果 | `'Nn'[v:searchforward]` |
| `r` | o | 远程 Flash 跳转 | `<Lua>` |
| `s` | n | Flash 快速跳转 | `<Lua>` |
| `s` | o | Flash 快速跳转 | `<Lua>` |
| `s` | x | Flash 快速跳转 | `<Lua>` |
| `t` | n | Flash 字符跳转（向右，停在字符前） | `<Lua>` |
| `t` | o | Flash 字符跳转（向右，停在字符前） | `<Lua>` |
| `t` | x | Flash 字符跳转（向右，停在字符前） | `<Lua>` |
| `{` | c | 对 "{}" 的打开操作 | `v:lua.MiniPairs.open("{}", "^[^\\]")` |
| `{` | i | 对 "{}" 的打开操作 | `v:lua.MiniPairs.open("{}", "^[^\\]")` |
| `}` | c | 对 "{}" 的闭合操作 | `v:lua.MiniPairs.close("{}", "^[^\\]")` |
| `}` | i | 对 "{}" 的闭合操作 | `v:lua.MiniPairs.close("{}", "^[^\\]")` |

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

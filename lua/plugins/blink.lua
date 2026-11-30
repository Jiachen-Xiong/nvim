-- 补全：<Tab> 确认候选，<Enter> 换行。
-- C/C++ 只保留预处理指令的 snippet（#include、#ifdef 等）。

local c_filetypes = { "c", "cpp", "objc", "objcpp", "cuda" }

local directives = {
    ["if"] = true,
    ifdef = true,
    ifndef = true,
    ["else"] = true,
    elif = true,
    endif = true,
    include = true,
    include_next = true,
    define = true,
    undef = true,
    pragma = true,
    ["error"] = true,
    warning = true,
    line = true,
}

local function filter_c_snippets(_, items)
    if not vim.tbl_contains(c_filetypes, vim.bo.filetype) then
        return items
    end

    return vim.tbl_filter(function(item)
        if item.kind ~= vim.lsp.protocol.CompletionItemKind.Snippet then
            return true
        end
        return directives[vim.trim(item.label or "")] == true
    end, items)
end

return {
    { "rafamadriz/friendly-snippets", enabled = false, optional = true },
    {
        "saghen/blink.cmp",
        dependencies = { "fang2hou/blink-copilot" },
        opts = {
            keymap = {
                preset = "super-tab",
            },
            sources = {
                default = { "lsp", "path", "snippets", "buffer", "copilot" },
                providers = {
                    lsp = {
                        transform_items = filter_c_snippets,
                    },
                    copilot = {
                        name = "copilot",
                        module = "blink-copilot",
                        score_offset = 100,
                        async = true,
                    },
                },
            },
        },
    },
}

-- 保存前去掉末尾多余的空行（文件以单个换行结尾）。

local skip_filetypes = {
    gitcommit = true,
    gitrebase = true,
    git = true,
}

local function should_skip(buf)
    return vim.bo[buf].buftype ~= ""
        or vim.bo[buf].binary
        or not vim.bo[buf].modifiable
        or vim.bo[buf].readonly
        or skip_filetypes[vim.bo[buf].filetype] == true
        or vim.api.nvim_buf_get_name(buf) == ""
end

local function trim_trailing_blank_lines(buf)
    local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)

    local last = #lines
    while last > 0 and vim.trim(lines[last]) == "" do
        last = last - 1
    end

    if last == 0 or last == #lines then
        return
    end

    vim.api.nvim_buf_set_lines(buf, last, -1, false, {})
end

vim.api.nvim_create_autocmd("BufWritePre", {
    group = vim.api.nvim_create_augroup("UserTrimEof", { clear = true }),
    callback = function(event)
        if vim.api.nvim_buf_is_valid(event.buf) and not should_skip(event.buf) then
            trim_trailing_blank_lines(event.buf)
        end
    end,
})

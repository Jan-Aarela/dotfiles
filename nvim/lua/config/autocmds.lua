-- vi:foldmethod=marker

-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- NvimTree & Undotree visibility switch {{{
vim.api.nvim_create_autocmd("FileType", {
    pattern = "undotree",
    callback = function()
        vim.cmd("vertical resize 40")
        for _, win in ipairs(vim.api.nvim_list_wins()) do
            local buf = vim.api.nvim_win_get_buf(win)
            local ft = vim.bo[buf].filetype
            if ft == "NvimTree" then
                vim.cmd("NvimTreeClose")
                break
            end
        end
    end,
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = "NvimTree",
    callback = function()
        for _, win in ipairs(vim.api.nvim_list_wins()) do
            local buf = vim.api.nvim_win_get_buf(win)
            local ft = vim.bo[buf].filetype
            if ft == "undotree" then
                vim.cmd("UndotreeHide")
                break
            end
        end
    end,
}) -- }}}

-- Autofold when opening a file
vim.api.nvim_create_autocmd("BufReadPost", {
    pattern = "*", -- Apply to all file types
    command = "set foldmethod=marker",
})

vim.api.nvim_create_autocmd("BufReadPost", {
    pattern = "*", -- Apply to all file types
    command = "normal zM",
})

-- vim.api.nvim_create_autocmd("TextYankPost", {
--   callback = function()
-- -- vim.highlight.on_yank({ hlgroup = "IncSearch", timeout = 200 })
--     vim.notify("Text Copied!", vim.log.levels.INFO)
--   end,
-- })

vim.api.nvim_create_autocmd("BufEnter", {
    callback = function()
        vim.opt.formatoptions:remove({ "c", "r", "o" })
    end,
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = "hjson",
    callback = function()
        -- Valitse joko "# %s" tai "// %s"
        vim.bo.commentstring = "# %s"
    end,
})

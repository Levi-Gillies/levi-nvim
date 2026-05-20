-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    -- Get the full list of arguments as a table, then grab the first one
    local args = vim.fn.argv()
    local first_arg = args[1]

    -- If there is a first argument and it's a directory, change directory
    if first_arg and vim.fn.isdirectory(first_arg) == 1 then
      vim.cmd("cd " .. first_arg)
    end
  end,
})

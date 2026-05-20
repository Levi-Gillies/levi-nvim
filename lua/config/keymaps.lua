-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
-- Override <leader>e to save the current file before opening Neo-tree
vim.keymap.set("n", "<leader>e", function()
  vim.cmd("silent! update") -- Saves the current file ONLY if it has been modified
  vim.cmd("Neotree toggle") -- Toggles the Neo-tree sidebar
end, { desc = "Save & Toggle Explorer" })

-- Press Enter in normal mode to add a blank line below and stay in normal mode
vim.keymap.set("n", "<CR>", "o<Esc>", { desc = "Insert blank line below" })

-- Smart up/down: Move by visual line unless a count (number) is given
vim.keymap.set({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true, desc = "Smart down" })
vim.keymap.set({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true, desc = "Smart up" })

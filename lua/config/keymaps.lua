-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Diff the current buffer against whatever other window(s) you also run this in.
-- Capital D since <leader>d is already the "debug" group.
vim.keymap.set("n", "<leader>D", "<cmd>diffthis<cr>", { desc = "Diff This" })

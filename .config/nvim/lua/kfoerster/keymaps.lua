-- disable recording
vim.keymap.set("n", "q", "<nop>", { desc = "Disable recording" })

vim.keymap.set("n", "<leader>mc", function()
  vim.api.nvim_buf_clear_namespace(0, vim.api.nvim_create_namespace("nvim.multicursor"), 0, -1)
end, { desc = "[M]ulticursor [C]lear" })
vim.keymap.set("n", "<leader>mf", function()
  vim.bo.follow = not vim.bo.follow
end, { desc = "[M]ulticursor [F]ollow toggle" })

-- fast buffer change
vim.keymap.set("n", "<leader><leader>", "<c-^>", { desc = "Switch to last buffer" })

-- window
vim.keymap.set("n", "<C-w>h", ":vertical resize -15<CR>", { desc = "Vertical resize (smaller)" })
vim.keymap.set("n", "<C-w>l", ":vertical resize +15<CR>", { desc = "Vertical resize (wider)" })

-- disable space since it's the leader key
vim.keymap.set({ "n", "v" }, "<Space>", "<Nop>", { silent = true, desc = "Disable space key" })

-- center buffer
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Page up and center" })
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Page down and center" })

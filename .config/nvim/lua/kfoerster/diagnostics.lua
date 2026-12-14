vim.diagnostic.config({
  virtual_text = true,
  severity_sort = true,
  underline = { severity = vim.diagnostic.severity.ERROR },
  jump = {
    on_jump = function(diagnostic, bufnr)
      if diagnostic then
        vim.diagnostic.open_float({ bufnr = bufnr, scope = "cursor", focus = false })
      end
    end,
  },
  float = {
    focusable = false,
    source = true,
    header = "",
  },
})

vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, { desc = "Show line [D]iagnostics" })
vim.keymap.set("n", "<leader>tt", function()
  if vim.fn.getqflist({ winid = 0 }).winid ~= 0 then
    vim.cmd.cclose()
  else
    vim.diagnostic.setqflist()
  end
end, { desc = "Toggle diagnostics list" })
vim.keymap.set("n", "<leader>tn", "<cmd>silent! cnext<CR>", { desc = "[N]ext list item" })
vim.keymap.set("n", "<leader>tp", "<cmd>silent! cprev<CR>", { desc = "[P]revious list item" })

vim.api.nvim_create_autocmd("DiagnosticChanged", {
  group = vim.api.nvim_create_augroup("DiagnosticList", { clear = true }),
  callback = function()
    local qf = vim.fn.getqflist({ winid = 0, title = 0 })
    if qf.winid ~= 0 and qf.title == "Diagnostics" then
      vim.diagnostic.setqflist({ open = false })
    end
  end,
})

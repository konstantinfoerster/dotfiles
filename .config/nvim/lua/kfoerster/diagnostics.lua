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

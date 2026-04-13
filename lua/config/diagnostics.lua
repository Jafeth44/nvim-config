vim.diagnostic.config({
  virtual_text = true,   -- shows error inline at end of line
  virtual_lines = false, -- shows error on a dedicated line below (more verbose)
  underline = true,
  update_in_insert = false,
  severity_sort = true,
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "󰅚 ", -- o "✘"
      [vim.diagnostic.severity.WARN] = "󰀪 ", -- o "▲"
      [vim.diagnostic.severity.HINT] = "󰌶 ", -- o "⚑"
      [vim.diagnostic.severity.INFO] = " ", -- o "ℹ"
    },
    numhl = {
      [vim.diagnostic.severity.ERROR] = "DiagnosticSignError",
      [vim.diagnostic.severity.WARN] = "DiagnosticSignWarn",
    },
  },
})

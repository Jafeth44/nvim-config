require("roslyn").setup({
  filewatching = "auto",
  extensions = {
    razor = {
      enabled = true,
    },
  },
})

vim.lsp.config("roslyn", {
  capabilities = require("blink.cmp").get_lsp_capabilities(),
})

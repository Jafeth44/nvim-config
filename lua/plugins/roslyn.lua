vim.pack.add({ "https://github.com/seblj/roslyn.nvim" })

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

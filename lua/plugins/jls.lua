vim.pack.add({ "https://github.com/idelice/nvim-jls" })

require("jls").setup({
  inlay_hints = { enabled = true },
})

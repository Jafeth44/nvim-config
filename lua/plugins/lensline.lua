-- lua/plugins/lensline.lua
vim.pack.add({ "https://github.com/oribarilan/lensline.nvim" })

require("lensline").setup({
  profiles = {
    {
      name = "default",
      providers = {
        {
          name = "usages",
          enabled = true,
          include = { "refs" },
          breakdown = false,
          show_zero = false,
          labels = { refs = "referencias", usages = "usos" },
        },
      },
      style = {
        highlight = "Comment",
        placement = "above", -- encima de la línea como VSCode
      },
    },
  },
})

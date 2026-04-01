-- plugins/whichkey.lua
vim.pack.add({ "https://github.com/folke/which-key.nvim" })

require("which-key").setup({
  preset = "helix",
  win = {
    border = "rounded",
    padding = { 1, 2 },
    wo = {
      winblend = 10,
    },
  },
  icons = {
    mappings = true,
    keys = {
      Up = " ",
      Down = " ",
      Left = " ",
      Right = " ",
      C = "󰘴 ",
      M = "󰘵 ",
      S = "󰘶 ",
      CR = "󰌑 ",
      Esc = "󱊷 ",
      Space = "󱁐 ",
    },
  },
})

vim.pack.add({"https://github.com/folke/snacks.nvim", 'https://github.com/nvim-tree/nvim-web-devicons'})

local snacks = require("snacks")

snacks.setup({
  bigfile = { enabled = true },
  dashboard = { enabled = false },
  explorer = {enabled = true, trash = true, win = { position = "left", width = 30 } },
  indent = { enabled = true },
  input = { enabled = true },
  notifier = { enabled = true },
  quickfile = { enabled = true },
  scroll = { enabled = true },
  statuscolumn = { enabled = true },
  words = { enabled = true },
  terminal = { enabled = true, win = { position = "bottom", height = 0.3 } },
  styles = {
    terminal = {
      wo = {
        winbar = "",
      }
    }
  }
})

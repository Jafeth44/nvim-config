vim.pack.add({ "https://github.com/folke/snacks.nvim" })

require("snacks").setup({
  bigfile = { enabled = true },
  dashboard = { enabled = false },
  explorer = {
    enabled = true,
    trash = true,
  },
  indent = { enabled = true, scope = { enabled = false } },
  input = { enabled = true },
  notifier = { enabled = true },
  quickfile = { enabled = true },
  scroll = { enabled = true },
  statuscolumn = { enabled = true },
  words = { enabled = true },
  picker = {
    enabled = true,
    sources = {
      explorer = {
        layout = {
          autohide = { "input" },
          layout = {
            width = 38,
          }
        }
      }
    }
  },
  terminal = { enabled = true },
})

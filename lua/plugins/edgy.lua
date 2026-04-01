vim.pack.add({"https://github.com/folke/edgy.nvim"})

require("edgy").setup({
  bottom = {
    {
      ft = "snacks_terminal",
      size = { height = 0.3 },
      title = "Terminal",
      filter = function(_buf, win)
        return vim.w[win].snacks_win
          and vim.w[win].snacks_win.position == "bottom"
          and vim.w[win].snacks_win.relative == "editor"
      end,
    },
  },
  left = {
    {
      ft = "snacks_picker_list",
      title = "Explorer",
      size = { width = 30 },
      filter = function(_buf, win)
        return vim.w[win].snacks_win
          and vim.w[win].snacks_win.position == "left"
      end,
    },
  },
})

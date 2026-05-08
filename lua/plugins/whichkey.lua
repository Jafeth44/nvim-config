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
  defer = function(ctx)
    return ctx.mode == "V" or ctx.mode == "<C-V>" or ctx.mode == "v"
  end,
})

require("which-key").add({
  { "<leader>c", group = "code" },
  { "<leader>b", group = "buffer" },
  { "<leader>g", group = "git" },
  { "<leader>q", group = "quit/session" },
  { "<leader>u", group = "ui/toggle" },
  { "<leader>w", group = "windows" },
  { "<leader>x", group = "diagnostics/quickfix" },
})

require("which-key").add({
  { "<leader>c", group = "code" },
  { "<leader>b", group = "buffer" },
  { "<leader>g", group = "git" },
  { "<leader>q", group = "quit/session" },
  { "<leader>u", group = "ui/toggle" },
  { "<leader>w", group = "windows" },
  { "<leader>x", group = "diagnostics/quickfix" },

  { "|",         group = "split" },

  { "|v",        "<cmd>vsplit<CR>",             desc = "vertical split" },
  { "|h",        "<cmd>split<CR>",              desc = "horizontal split" },

  {
    "|n",
    function()
      vim.cmd("vsplit")
      vim.cmd("enew")
    end,
    desc = "vertical split (new buffer)"
  },

  { "|l", "<C-w>l", desc = "go right" },
  { "|k", "<C-w>k", desc = "go up" },
  { "|j", "<C-w>j", desc = "go down" },
  { "|h", "<C-w>h", desc = "go left" },
})

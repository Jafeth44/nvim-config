vim.pack.add({ "https://github.com/folke/flash.nvim" })

require("flash").setup({
  modes = {
    char = {
      enabled = true,
      jump_labels = true,
    },
    search = {
      enabled = true,
    },
  },
})

local map = vim.keymap.set
map({ "n", "x", "o" }, "s",     function() require("flash").jump() end,             { desc = "Flash Jump" })
map({ "n", "x", "o" }, "S",     function() require("flash").treesitter() end,       { desc = "Flash Treesitter" })
map("o",               "r",     function() require("flash").remote() end,            { desc = "Remote Flash" })
map({ "o", "x" },     "R",     function() require("flash").treesitter_search() end, { desc = "Flash Treesitter Search" })
map("c",               "<c-s>", function() require("flash").toggle() end,            { desc = "Toggle Flash Search" })

-- Flash + Surround
map("n", "ys", function()
  require("flash").jump({
    action = function(match, state)
      state:hide()
      vim.api.nvim_win_set_cursor(match.win, match.pos)
      require("mini.surround").add("n")
    end,
  })
end, { desc = "Flash Surround Add" })

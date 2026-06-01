vim.pack.add({ "https://github.com/hiphish/rainbow-delimiters.nvim" })

local rainbow = require("rainbow-delimiters")

vim.g.rainbow_delimiters = {
  strategy = {
    [""] = rainbow.strategy["global"],
    ["html"] = rainbow.strategy["noop"],
  },
  query = {
    [""] = "rainbow-delimiters",
  },
  highlight = {
    "RainbowDelimiterGold",
    "RainbowDelimiterPurple",
    "RainbowDelimiterOrange",
    "RainbowDelimiterGreen",
    "RainbowDelimiterBlue",
    "RainbowDelimiterTeal",
    "RainbowDelimiterRed",
  },
}

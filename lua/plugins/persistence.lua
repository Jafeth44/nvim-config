-- plugins/persistence.lua
-- Session persistence: auto-saves session on exit, restore it manually.
vim.pack.add({ "https://github.com/folke/persistence.nvim" })

require("persistence").setup({
  -- don't restore terminal/quickfix/scratch buffers
  options = { "buffers", "curdir", "tabpages", "winsize", "help", "globals", "skiprtp", "folds" },
})

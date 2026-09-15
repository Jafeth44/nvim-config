vim.pack.add({
  "https://github.com/nvzone/volt", -- dependencia de minty
  "https://github.com/nvzone/minty",
})

vim.keymap.set("n", "<leader>cp", "<cmd>Huefy<cr>", { desc = "Color picker (Huefy)" })
vim.keymap.set("n", "<leader>cs", "<cmd>Shades<cr>", { desc = "Color shades" })

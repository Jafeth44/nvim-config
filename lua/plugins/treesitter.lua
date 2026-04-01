vim.pack.add({
  { src = "https://github.com/nvim-treesitter/nvim-treesitter" },
  { src = "https://github.com/nvim-treesitter/nvim-treesitter-textobjects" },
})

require("nvim-treesitter").setup({
  ensure_installed = {
    "lua", "vim", "vimdoc",
    "javascript", "typescript", "tsx",
    "html", "css",
    "json", "yaml", "toml",
    "markdown", "markdown_inline",
    "bash",
    "swift",
    "dart",
  },
  highlight = { enable = true },
  indent = { enable = true },
})

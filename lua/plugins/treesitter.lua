vim.pack.add({
  "https://github.com/nvim-treesitter/nvim-treesitter",
  "https://github.com/lewis6991/ts-install.nvim",
})

-- Disable nvim-treesitter taking over, we only want its queries
vim.g.loaded_nvim_treesitter = 1

require("ts-install").setup({
  ensure_install = {
    "lua", "vim", "vimdoc",
    "javascript", "typescript", "tsx",
    "html", "css", "json", "yaml",
    "toml", "markdown", "markdown_inline",
    "bash", "swift", "dart", "java", "rust", "ron",
  },
  auto_install = true,
})

-- Highlighting is started generically for any filetype with an installed
-- parser by the FileType autocmd in config/diagnostics.lua.

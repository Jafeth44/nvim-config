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
    "bash", "swift", "dart", "java",
  },
  auto_install = true,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = {
    "lua", "vim", "javascript", "typescript", "tsx",
    "html", "css", "json", "yaml", "toml", "markdown",
    "bash", "swift", "dart", "java",
  },
  callback = function(args)
    pcall(vim.treesitter.start, args.buf)
  end,
})

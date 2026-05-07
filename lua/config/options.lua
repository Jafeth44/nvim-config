if vim.env.VSCODE then
  vim.g.vscode = true
end

-- lenguajes de 2 espacios
vim.api.nvim_create_autocmd("FileType", {
  pattern = {
    "javascript",
    "javascriptreact",
    "typescript",
    "typescriptreact",
    "html",
    "css",
    "json",
    "yaml",
    "lua",
    "dart",
  },
  callback = function()
    vim.opt_local.tabstop = 2
    vim.opt_local.shiftwidth = 2
    vim.opt_local.expandtab = true
  end,
})

-- lenguajes de 4 espacios
vim.api.nvim_create_autocmd("FileType", {
  pattern = {
    "java",
    "c",
    "cs",
    "cpp",
    "csharp",
    "python",
    "go",
    "rust",
    "swift",
  },
  callback = function()
    vim.opt_local.tabstop = 4
    vim.opt_local.shiftwidth = 4
    vim.opt_local.expandtab = true
  end,
})

-- highling a la hora de hacer yank
vim.api.nvim_set_hl(0, "YankHighlight", { bg = "#FF8800", fg = "#555555" })

vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function()
    vim.hl.on_yank({ higroup = "YankHighlight", timeout = 300 })
  end,
})

-- se asegura que las keywords tengan el highlight deseado
vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "tokyonight*",
  callback = function()
    for _, group in ipairs(vim.fn.getcompletion("@keyword", "highlight")) do
      local ok, existing = pcall(vim.api.nvim_get_hl, 0, { name = group, link = false })
      if ok and type(existing) == "table" then
        vim.api.nvim_set_hl(
          0,
          group,
          vim.tbl_extend("force", existing, {
            bold = true,
            italic = true,
          })
        )
      end
    end
  end,
})

vim.api.nvim_create_autocmd("BufEnter", {
  callback = function()
    local buffers = vim.fn.getbufinfo({ buflisted = 1 })

    if #buffers == 1 then
      local ft = vim.bo[buffers[1].bufnr].filetype
      if ft == "snacks_explorer" then
        vim.cmd("qa")
      end
    end
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "razor", "cs" },
  callback = function()
    vim.treesitter.start()
  end,
})

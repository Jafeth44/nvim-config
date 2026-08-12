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

-- highlight a la hora de hacer yank
vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function()
    vim.highlight.on_yank({ higroup = "YankFlash", timeout = 200 })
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
  callback = function(args)
    local ft = vim.bo[args.buf].filetype
    local lang = vim.treesitter.language.get_lang(ft) or ft
    local ok = pcall(vim.treesitter.language.add, lang)
    if ok then
      pcall(vim.treesitter.start, args.buf, lang)
    end
  end,
})

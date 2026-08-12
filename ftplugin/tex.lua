-- LaTeX-specific settings and keymaps (loaded only for .tex buffers)
local map = vim.keymap.set
local bufopts = { buffer = true, silent = true }

-- ─── VimTeX-related buffer options ───────────────────────────────
vim.opt_local.conceallevel = 2
vim.opt_local.spell = true
vim.opt_local.spelllang = "es,en" -- you write in both languages
vim.opt_local.textwidth = 0
vim.opt_local.wrap = true
vim.opt_local.linebreak = true

-- ─── Keymaps (mirroring VimTeX defaults but explicit, which-key friendly) ───
map("n", "<leader>ll", "<plug>(vimtex-compile)",
  vim.tbl_extend("force", bufopts, { desc = "LaTeX: compile (continuous)" }))
map("n", "<leader>lk", "<plug>(vimtex-stop)", vim.tbl_extend("force", bufopts, { desc = "LaTeX: stop compilation" }))
map("n", "<leader>lv", "<plug>(vimtex-view)",
  vim.tbl_extend("force", bufopts, { desc = "LaTeX: view/forward-search PDF" }))
map("n", "<leader>le", "<plug>(vimtex-errors)",
  vim.tbl_extend("force", bufopts, { desc = "LaTeX: show errors (quickfix)" }))
map("n", "<leader>lc", "<plug>(vimtex-clean)", vim.tbl_extend("force", bufopts, { desc = "LaTeX: clean aux files" }))
map("n", "<leader>lC", "<plug>(vimtex-clean-full)",
  vim.tbl_extend("force", bufopts, { desc = "LaTeX: clean aux files (full)" }))
map("n", "<leader>lt", "<plug>(vimtex-toc-open)",
  vim.tbl_extend("force", bufopts, { desc = "LaTeX: open table of contents" }))
map("n", "<leader>li", "<plug>(vimtex-info)", vim.tbl_extend("force", bufopts, { desc = "LaTeX: project info" }))

-- Text objects / motions VimTeX provides (worth having explicit desc for which-key)
map({ "n", "x" }, "ic", "<plug>(vimtex-ic)", vim.tbl_extend("force", bufopts, { desc = "LaTeX: inner command" }))
map({ "n", "x" }, "ac", "<plug>(vimtex-ac)", vim.tbl_extend("force", bufopts, { desc = "LaTeX: a command" }))
map({ "n", "x" }, "ie", "<plug>(vimtex-ie)", vim.tbl_extend("force", bufopts, { desc = "LaTeX: inner environment" }))
map({ "n", "x" }, "ae", "<plug>(vimtex-ae)", vim.tbl_extend("force", bufopts, { desc = "LaTeX: a environment" }))

-- Jump between sections (pairs nicely with flash.nvim style navigation you already use)
map("n", "]]", "<plug>(vimtex-]])", vim.tbl_extend("force", bufopts, { desc = "LaTeX: next section" }))
map("n", "[[", "<plug>(vimtex-[[)", vim.tbl_extend("force", bufopts, { desc = "LaTeX: prev section" }))

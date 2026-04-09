if vim.env.VSCODE then
	vim.g.vscode = true
end

vim.api.nvim_create_autocmd("FileType", {
	pattern = { "snacks_picker_list", "snacks_picker_input", "snacks_terminal", "snacks_explorer" },
	callback = function()
		vim.opt_local.winbar = ""
		vim.opt_local.statusline = " "
	end,
})

vim.api.nvim_create_autocmd("QuitPre", {
	callback = function()
		local wins = vim.api.nvim_list_wins()
		for _, win in ipairs(wins) do
			local buf = vim.api.nvim_win_get_buf(win)
			local ft = vim.bo[buf].filetype
			if ft:match("^snacks_") then
				vim.api.nvim_win_close(win, true)
			end
		end
	end,
})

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

-- 4 espacios
vim.api.nvim_create_autocmd("FileType", {
	pattern = {
		"java",
		"c",
		"cpp",
		"csharp",
		"python",
		"go",
		"rust",
	},
	callback = function()
		vim.opt_local.tabstop = 4
		vim.opt_local.shiftwidth = 4
		vim.opt_local.expandtab = true
	end,
})

vim.api.nvim_set_hl(0, "YankHighlight", { bg = "#FF8800", fg = "#555555" })

vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function()
		vim.highlight.on_yank({ higroup = "YankHighlight", timeout = 300 })
	end,
})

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

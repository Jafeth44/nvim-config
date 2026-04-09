vim.pack.add({
	"https://github.com/nvim-treesitter/nvim-treesitter",
})

require("nvim-treesitter").setup({
	-- quita highlight = { enable = true }, ya no funciona
	install_dir = vim.fn.stdpath("data") .. "/site",
})

-- Activar treesitter highlight por filetype
vim.api.nvim_create_autocmd("FileType", {
	pattern = {
		"lua",
		"vim",
		"javascript",
		"typescript",
		"tsx",
		"html",
		"css",
		"json",
		"yaml",
		"toml",
		"markdown",
		"bash",
		"swift",
		"dart",
		"java",
	},
	callback = function()
		vim.treesitter.start()
	end,
})

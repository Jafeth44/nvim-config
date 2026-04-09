vim.pack.add({ "https://github.com/folke/tokyonight.nvim" })
--@class tokyonight.Config
require("tokyonight").setup({
	transparent = true,
	style = "storm",
	styles = {
		sidebars = "transparent",
		floats = "transparent",
	},
})

vim.cmd("colorscheme tokyonight")

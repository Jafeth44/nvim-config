vim.pack.add({ "https://github.com/nvim-tree/nvim-web-devicons" })

require("nvim-web-devicons").setup({
	override_by_filename = {},
	override_by_extension = {},
	override = {
		src = {
			icon = "󰴉",
			color = "#61afef",
			name = "Src",
		},
		dist = {
			icon = "󰏗",
			color = "#e5c07b",
			name = "Dist",
		},
		build = {
			icon = "󰛓",
			color = "#e06c75",
			name = "Build",
		},
		out = {
			icon = "󰏗",
			color = "#e5c07b",
			name = "Out",
		},
		node_modules = {
			icon = "",
			color = "#98c379",
			name = "NodeModules",
		},
		public = {
			icon = "󰉌",
			color = "#e06c75",
			name = "Public",
		},
		assets = {
			icon = "󰉏",
			color = "#e5c07b",
			name = "Assets",
		},
		components = {
			icon = "󰡀",
			color = "#61afef",
			name = "Components",
		},
	},
})

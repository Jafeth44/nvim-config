vim.diagnostic.config({
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = "󰅚 ", -- o "✘"
			[vim.diagnostic.severity.WARN] = "󰀪 ", -- o "▲"
			[vim.diagnostic.severity.HINT] = "󰌶 ", -- o "⚑"
			[vim.diagnostic.severity.INFO] = " ", -- o "ℹ"
		},
		numhl = {
			[vim.diagnostic.severity.ERROR] = "DiagnosticSignError",
			[vim.diagnostic.severity.WARN] = "DiagnosticSignWarn",
		},
	},
})

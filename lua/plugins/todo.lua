-- plugins/todo.lua
vim.pack.add({ "https://github.com/folke/todo-comments.nvim" })

require("todo-comments").setup({
	signs = true,
	keywords = {
		FIX = { icon = " ", color = "error", alt = { "FIXME", "BUG", "FIXIT", "ISSUE" } },
		TODO = { icon = " ", color = "info" },
		HACK = { icon = " ", color = "warning" },
		WARN = { icon = " ", color = "warning", alt = { "WARNING", "XXX" } },
		PERF = { icon = " ", alt = { "OPTIM", "PERFORMANCE", "OPTIMIZE" } },
		NOTE = { icon = " ", color = "hint", alt = { "INFO" } },
		TEST = { icon = "⏲ ", color = "test", alt = { "TESTING", "PASSED", "FAILED" } },
	},
})

local map = vim.keymap.set
map("n", "]t", function()
	require("todo-comments").jump_next()
end, { desc = "Next Todo" })
map("n", "[t", function()
	require("todo-comments").jump_prev()
end, { desc = "Prev Todo" })
map("n", "<leader>xt", "<cmd>Trouble todo toggle<cr>", { desc = "Todo List" })
map("n", "<leader>st", "<cmd>TodoSnacks<cr>", { desc = "Search Todos" })

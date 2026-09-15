-- Fork "drop-in" de nvim-web-devicons con el set de iconos + colores del
-- Material Icon Theme de VSCode (requiere Nerd Font >= v3.2.0). Expone el
-- mismo modulo `nvim-web-devicons`, asi que lualine (que depende de ese
-- nombre de modulo) y cualquier otro plugin que lo consuma reciben los
-- iconos "material" sin cambios adicionales.
vim.pack.add({ "https://github.com/DaikyXendo/nvim-material-icon" })

require("nvim-web-devicons").setup({
	default = true,
})

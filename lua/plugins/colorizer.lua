vim.pack.add({ "https://github.com/catgoose/nvim-colorizer.lua" })

require("colorizer").setup({
	user_default_options = {
		suppress_deprecation = true,
		RRGGBBAA = true, -- #RRGGBBAA hex codes
		AARRGGBB = true, -- 0xAARRGGBB hex codes
		rgb_fn = true, -- CSS rgb() and rgba() functions
		hsl_fn = true, -- CSS hsl() and hsla() functions
		names = false, -- don't colorize CSS color names (red, blue, white, ...)
		-- Highlighting mode.  'background'|'foreground'|'virtualtext'
		mode = "background", -- Set the display mode
	},
})

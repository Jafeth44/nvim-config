vim.g.mapleader = " "      -- space for leader
vim.g.maplocalleader = " " -- space for localleader
vim.opt.runtimepath:append(vim.fn.expand("~/.local/share/nvim/ts-install"))

-- Disable unused built-in plugins to shave startup time.
-- netrw is replaced by snacks.explorer; the rest are legacy archive/help
-- browsers this config never touches (`gx` still works via core vim.ui.open).
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.g.loaded_netrwSettings = 1
vim.g.loaded_netrwFileHandlers = 1
vim.g.loaded_gzip = 1
vim.g.loaded_zip = 1
vim.g.loaded_zipPlugin = 1
vim.g.loaded_tar = 1
vim.g.loaded_tarPlugin = 1
vim.g.loaded_2html_plugin = 1
vim.g.loaded_getscript = 1
vim.g.loaded_getscriptPlugin = 1
vim.g.loaded_vimball = 1
vim.g.loaded_vimballPlugin = 1
vim.g.loaded_logipat = 1
vim.g.loaded_rrhelper = 1
vim.g.loaded_tutor_mode_plugin = 1
vim.g.loaded_spellfile_plugin = 1

-- vimtex global config
if vim.fn.has("mac") == 1 then
  vim.g.vimtex_view_method = "skim"
  vim.g.vimtex_view_skim_sync = 1     -- sync cursor position on view
  vim.g.vimtex_view_skim_activate = 1 -- focus Skim on view
else
  -- zathura_simple skips xdotool, which can't see native Wayland windows
  vim.g.vimtex_view_method = "zathura_simple"
end

vim.g.vimtex_compiler_method = "latexmk"
vim.g.vimtex_compiler_latexmk = {
  build_dir = "build", -- keep aux/log/pdf clutter out of your project root
  continuous = 1,
  options = {
    "-interaction=nonstopmode",
    "-synctex=1",
    "-shell-escape",
  },
}

vim.g.vimtex_quickfix_mode = 0          -- don't steal focus on warnings/errors
vim.g.vimtex_quickfix_open_on_warning = 0
vim.g.vimtex_syntax_conceal_disable = 0 -- keep conceal for math symbols
vim.g.vimtex_syntax_enabled = 0         -- Treesitter handles highlighting; silences VimTeX's startup notice

-- Prevent VimTeX from clobbering your own folding setup (mini.nvim / treesitter)
vim.g.vimtex_fold_enabled = 0

-- Load extra configurations and plugins
require("config.options")
require("config.autocmds")
require("config.keymaps")
require("config.diagnostics")
require("plugins")

vim.cmd.colorscheme("kami")

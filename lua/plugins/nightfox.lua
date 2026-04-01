vim.pack.add({'https://github.com/EdenEast/nightfox.nvim'})

require('nightfox').setup({  
  options = {
    -- Compiled file's destination location
    compile_path = vim.fn.stdpath("cache") .. "/nightfox",
    compile_file_suffix = "_compiled", -- Compiled file suffix
    transparent = true,     -- Disable setting background
    terminal_colors = false,  -- Set terminal colors (vim.g.terminal_color_*) used in `:terminal`
    dim_inactive = false,    -- Non focused panes set to alternative background
    module_default = true,   -- Default enable value for modules
    colorblind = {
      enable = false,        -- Enable colorblind support
      simulate_only = false, -- Only show simulated colorblind colors and not diff shifted
      severity = {
        protan = 0,          -- Severity [0,1] for protan (red)
        deutan = 0,          -- Severity [0,1] for deutan (green)
        tritan = 0,          -- Severity [0,1] for tritan (blue)
      },
    },
    styles = {               -- Style to be applied to different syntax groups
      comments = "NONE",     -- Value is any valid attr-list value `:help attr-list`
      conditionals = "NONE",
      constants = "NONE",
      functions = "NONE",
      keywords = "bold,italic",
      numbers = "NONE",
      operators = "NONE",
      strings = "NONE",
      types = "NONE",
      variables = "NONE",
    },
    inverse = {             -- Inverse highlight for different types
      match_paren = false,
      visual = false,
      search = false,
    },
    modules = {             -- List of various plugins and additional options
      -- ...
    },
  },
  palettes = {},
  specs = {},
  groups = {},
})

-- setup must be called before loading
vim.cmd("colorscheme duskfox")

-- Transparent backgrounds for snacks windows
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "NONE" })
vim.api.nvim_set_hl(0, "FloatBorder", { bg = "NONE" })
vim.api.nvim_set_hl(0, "SnacksExplorer", { bg = "NONE" })
vim.api.nvim_set_hl(0, "SnacksTerminal", { bg = "NONE" })
vim.api.nvim_set_hl(0, "SnacksPicker", { bg = "NONE" })
vim.api.nvim_set_hl(0, "SnacksPickerList", { bg = "NONE" })
vim.api.nvim_set_hl(0, "SnacksPickerInput", { bg = "NONE" })
vim.api.nvim_set_hl(0, "SnacksNormal", { bg = "NONE" })
vim.api.nvim_set_hl(0, "SnacksWin", { bg = "NONE" })

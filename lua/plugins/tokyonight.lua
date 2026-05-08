vim.pack.add({ "https://github.com/folke/tokyonight.nvim" })
--@class tokyonight.Config
require("tokyonight").setup({
  transparent = true,
  style = "storm",
  styles = {
    sidebars = "transparent",
    floats = "transparent",
  },
  -- style = 'night',
  cache = false,                                         -- avoid stale results while iterating
  on_highlights = function(hl, c)
    local subtle                             = '#8c98b3' -- subtle color for comments and line numbers
    hl.Comment                               = { fg = subtle, italic = false }
    hl.Docstring                             = { fg = subtle, italic = false }
    hl.LineNr                                = { fg = subtle }
    hl.LineNrAbove                           = { fg = subtle }
    hl.LineNrBelow                           = { fg = subtle }
    hl.Visual                                = { bg = '#445b9b' }

    -- Global docstring style
    hl.Docstring                             = { fg = subtle, italic = false }
    hl['@string.documentation']              = { link = 'Docstring' }
    hl['@comment.documentation']             = { link = 'Docstring' }
    hl['@lsp.mod.documentation']             = { link = 'Docstring' }
    hl['@lsp.typemod.comment.documentation'] = { link = 'Docstring' }
    hl['@lsp.typemod.string.documentation']  = { link = 'Docstring' }

    -- Flash.nvim – softer, better contrast
    hl.FlashBackdrop                         = { link = 'Comment' } -- dim background
    hl.FlashMatch                            = { bg = c.bg_highlight, fg = c.fg, bold = true }
    hl.FlashCurrent                          = { bg = c.blue, fg = c.fg, bold = true }
    hl.FlashLabel                            = { bg = c.yellow, fg = c.bg, bold = true }

    -- Punctuation, make it more subtle
    hl['@punctuation.bracket']               = { fg = subtle }
    hl['@punctuation.delimiter']             = { fg = subtle }
    hl['@punctuation.special']               = { fg = subtle }
    -- hl['@operator']                          = { fg = subtle }
  end,
})

-- vim.cmd("colorscheme tokyonight")
vim.cmd.colorscheme("vscode2026")

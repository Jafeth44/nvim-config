-- Lualine theme for Kami
-- Place at: ~/.config/nvim/lua/lualine/themes/kami.lua
--
-- Switches automatically with vim.o.background:
--   vim.o.background = "dark"   → dark variant
--   vim.o.background = "light"  → light variant

local is_light = vim.o.background == "light"
local M        = {}

if not is_light then

  -- ── Dark palette ──────────────────────────────────────────────────────────
  local bg0    = "#1d252e" -- statusline bar background
  local bg2    = "#344454" -- inactive / secondary sections
  local bg3    = "#344454" -- middle sections (x, y)
  local fg0    = "#BBBEBF" -- primary text
  local fg1    = "#8C8C8C" -- muted text
  local fg3    = "#2A2B2C" -- very faint / borders
  local accent = "#3994BC" -- normal mode
  local purple = "#d2a8ff" -- visual mode
  local cyan   = "#7ee787" -- insert mode
  local yellow = "#ffa657" -- command mode
  local orange = "#ff7b72" -- replace mode
  local teal   = "#72c4c7" -- terminal mode

  M.normal   = {
    a = { fg = bg0, bg = accent, gui = "bold" },
    b = { fg = fg0, bg = bg2 },
    c = { fg = fg1, bg = bg0 },
    x = { fg = fg1, bg = bg0 },
    y = { fg = fg0, bg = bg3 },
    z = { fg = bg0, bg = accent, gui = "bold" },
  }
  M.insert   = {
    a = { fg = bg0, bg = cyan, gui = "bold" },
    b = { fg = fg0, bg = bg2 },
    c = { fg = fg1, bg = bg0 },
    x = { fg = fg1, bg = bg0 },
    y = { fg = fg0, bg = bg3 },
    z = { fg = bg0, bg = cyan, gui = "bold" },
  }
  M.visual   = {
    a = { fg = bg0, bg = purple, gui = "bold" },
    b = { fg = fg0, bg = bg2 },
    c = { fg = fg1, bg = bg0 },
    x = { fg = fg1, bg = bg0 },
    y = { fg = fg0, bg = bg3 },
    z = { fg = bg0, bg = purple, gui = "bold" },
  }
  M.replace  = {
    a = { fg = bg0, bg = orange, gui = "bold" },
    b = { fg = fg0, bg = bg2 },
    c = { fg = fg1, bg = bg0 },
    x = { fg = fg1, bg = bg0 },
    y = { fg = fg0, bg = bg3 },
    z = { fg = bg0, bg = orange, gui = "bold" },
  }
  M.command  = {
    a = { fg = bg0, bg = yellow, gui = "bold" },
    b = { fg = fg0, bg = bg2 },
    c = { fg = fg1, bg = bg0 },
    x = { fg = fg1, bg = bg0 },
    y = { fg = fg0, bg = bg3 },
    z = { fg = bg0, bg = yellow, gui = "bold" },
  }
  M.terminal = {
    a = { fg = bg0, bg = teal, gui = "bold" },
    b = { fg = fg0, bg = bg2 },
    c = { fg = fg1, bg = bg0 },
    x = { fg = fg1, bg = bg0 },
    y = { fg = fg0, bg = bg3 },
    z = { fg = bg0, bg = teal, gui = "bold" },
  }
  M.inactive = {
    a = { fg = fg1, bg = bg0 },
    b = { fg = fg1, bg = bg0 },
    c = { fg = fg3, bg = bg0 },
    x = { fg = fg3, bg = bg0 },
    y = { fg = fg1, bg = bg0 },
    z = { fg = fg1, bg = bg0 },
  }

else

  -- ── Light palette ─────────────────────────────────────────────────────────
  -- Derived from the dark palette — same hues, adjusted for a light background
  --   bg0    #1d252e → #e4e8ec  (same cool blue-grey, lightened to near-white)
  --   bg2    #344454 → #c8d3de  (same hue, lightened for secondary sections)
  --   bg3    #344454 → #c8d3de  (same as bg2)
  --   fg0    #BBBEBF → #1a1a1a  (primary text, near-black)
  --   fg1    #8C8C8C → #5a6472  (muted, cool-grey family)
  --   fg3    #2A2B2C → #d4d6d8  (very faint, for inactive c/x sections)
  --   accent #3994BC → #1972a0  (same hue, slightly deeper)
  --   purple #d2a8ff → #6c35b5  (same hue, darkened)
  --   cyan   #7ee787 → #106d48  (same hue, darkened)
  --   yellow #ffa657 → #8a4b08  (same hue, darkened amber-brown)
  --   orange #ff7b72 → #c0392b  (same hue, deepened)
  --   teal   #72c4c7 → #0e7c6e  (same hue, darkened)

  local bg0    = "#e4e8ec" -- statusline bar background  ← #1d252e lightened
  local bg2    = "#c8d3de" -- inactive / secondary sections ← #344454 lightened
  local bg3    = "#c8d3de" -- middle sections (x, y)
  local fg0    = "#1a1a1a" -- primary text
  local fg1    = "#5a6472" -- muted text
  local fg3    = "#b0b8c1" -- very faint / inactive text
  local accent = "#1972a0" -- normal mode    ← #3994BC deepened
  local purple = "#6c35b5" -- visual mode    ← #d2a8ff darkened
  local cyan   = "#106d48" -- insert mode    ← #7ee787 darkened
  local yellow = "#8a4b08" -- command mode   ← #ffa657 darkened
  local orange = "#c0392b" -- replace mode   ← #ff7b72 deepened
  local teal   = "#0e7c6e" -- terminal mode  ← #72c4c7 darkened

  M.normal   = {
    a = { fg = "#ffffff", bg = accent, gui = "bold" },
    b = { fg = fg0,       bg = bg2 },
    c = { fg = fg1,       bg = bg0 },
    x = { fg = fg1,       bg = bg0 },
    y = { fg = fg0,       bg = bg3 },
    z = { fg = "#ffffff", bg = accent, gui = "bold" },
  }
  M.insert   = {
    a = { fg = "#ffffff", bg = cyan, gui = "bold" },
    b = { fg = fg0,       bg = bg2 },
    c = { fg = fg1,       bg = bg0 },
    x = { fg = fg1,       bg = bg0 },
    y = { fg = fg0,       bg = bg3 },
    z = { fg = "#ffffff", bg = cyan, gui = "bold" },
  }
  M.visual   = {
    a = { fg = "#ffffff", bg = purple, gui = "bold" },
    b = { fg = fg0,       bg = bg2 },
    c = { fg = fg1,       bg = bg0 },
    x = { fg = fg1,       bg = bg0 },
    y = { fg = fg0,       bg = bg3 },
    z = { fg = "#ffffff", bg = purple, gui = "bold" },
  }
  M.replace  = {
    a = { fg = "#ffffff", bg = orange, gui = "bold" },
    b = { fg = fg0,       bg = bg2 },
    c = { fg = fg1,       bg = bg0 },
    x = { fg = fg1,       bg = bg0 },
    y = { fg = fg0,       bg = bg3 },
    z = { fg = "#ffffff", bg = orange, gui = "bold" },
  }
  M.command  = {
    a = { fg = "#ffffff", bg = yellow, gui = "bold" },
    b = { fg = fg0,       bg = bg2 },
    c = { fg = fg1,       bg = bg0 },
    x = { fg = fg1,       bg = bg0 },
    y = { fg = fg0,       bg = bg3 },
    z = { fg = "#ffffff", bg = yellow, gui = "bold" },
  }
  M.terminal = {
    a = { fg = "#ffffff", bg = teal, gui = "bold" },
    b = { fg = fg0,       bg = bg2 },
    c = { fg = fg1,       bg = bg0 },
    x = { fg = fg1,       bg = bg0 },
    y = { fg = fg0,       bg = bg3 },
    z = { fg = "#ffffff", bg = teal, gui = "bold" },
  }
  M.inactive = {
    a = { fg = fg1, bg = bg0 },
    b = { fg = fg1, bg = bg0 },
    c = { fg = fg3, bg = bg0 },
    x = { fg = fg3, bg = bg0 },
    y = { fg = fg1, bg = bg0 },
    z = { fg = fg1, bg = bg0 },
  }

end

return M

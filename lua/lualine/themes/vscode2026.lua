-- Lualine theme for vscode2026
-- Place at: ~/.config/nvim/lua/lualine/themes/vscode2026.lua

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

local M      = {}

M.normal     = {
  a = { fg = bg0, bg = accent, gui = "bold" },
  b = { fg = fg0, bg = bg2 },
  c = { fg = fg1, bg = bg0 },
  x = { fg = fg1, bg = bg0 },
  y = { fg = fg0, bg = bg3 },
  z = { fg = bg0, bg = accent, gui = "bold" },
}

M.insert     = {
  a = { fg = bg0, bg = cyan, gui = "bold" },
  b = { fg = fg0, bg = bg2 },
  c = { fg = fg1, bg = bg0 },
  x = { fg = fg1, bg = bg0 },
  y = { fg = fg0, bg = bg3 },
  z = { fg = bg0, bg = cyan, gui = "bold" },
}

M.visual     = {
  a = { fg = bg0, bg = purple, gui = "bold" },
  b = { fg = fg0, bg = bg2 },
  c = { fg = fg1, bg = bg0 },
  x = { fg = fg1, bg = bg0 },
  y = { fg = fg0, bg = bg3 },
  z = { fg = bg0, bg = purple, gui = "bold" },
}

M.replace    = {
  a = { fg = bg0, bg = orange, gui = "bold" },
  b = { fg = fg0, bg = bg2 },
  c = { fg = fg1, bg = bg0 },
  x = { fg = fg1, bg = bg0 },
  y = { fg = fg0, bg = bg3 },
  z = { fg = bg0, bg = orange, gui = "bold" },
}

M.command    = {
  a = { fg = bg0, bg = yellow, gui = "bold" },
  b = { fg = fg0, bg = bg2 },
  c = { fg = fg1, bg = bg0 },
  x = { fg = fg1, bg = bg0 },
  y = { fg = fg0, bg = bg3 },
  z = { fg = bg0, bg = yellow, gui = "bold" },
}

M.terminal   = {
  a = { fg = bg0, bg = teal, gui = "bold" },
  b = { fg = fg0, bg = bg2 },
  c = { fg = fg1, bg = bg0 },
  x = { fg = fg1, bg = bg0 },
  y = { fg = fg0, bg = bg3 },
  z = { fg = bg0, bg = teal, gui = "bold" },
}

M.inactive   = {
  a = { fg = fg1, bg = bg0 },
  b = { fg = fg1, bg = bg0 },
  c = { fg = fg3, bg = bg0 },
  x = { fg = fg3, bg = bg0 },
  y = { fg = fg1, bg = bg0 },
  z = { fg = fg1, bg = bg0 },
}

return M

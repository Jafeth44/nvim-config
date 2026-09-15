vim.pack.add({ "https://github.com/echasnovski/mini.nvim" })

require("mini.pairs").setup()
require("mini.surround").setup({
  mappings = {
    add = "gsa",
    delete = "gsd",
    replace = "gsr",
    find = "gsf",
    find_left = "gsF",
    highlight = "gsh",
    update_n_lines = "gsn",
  },
})
require("mini.ai").setup({
  n_lines = 500,
  custom_textobjects = {
    -- whole buffer
    g = function()
      local from = { line = 1, col = 1 }
      local to = {
        line = vim.fn.line("$"),
        col = math.max(vim.fn.getline("$"):len(), 1),
      }
      return { from = from, to = to }
    end,
    -- treesitter text objects
    o = require("mini.ai").gen_spec.treesitter({
      a = { "@block.outer", "@conditional.outer", "@loop.outer" },
      i = { "@block.inner", "@conditional.inner", "@loop.inner" },
    }),
    f = require("mini.ai").gen_spec.treesitter({
      a = "@function.outer",
      i = "@function.inner",
    }),
    c = require("mini.ai").gen_spec.treesitter({
      a = "@class.outer",
      i = "@class.inner",
    }),
    t = { "<([%p%w]-)%f[^<%w][^<>]->.-</%1>", "^<.->().*()</[^/]->$" }, -- tags
    d = { "%f[%d]%d+" },                                                -- digits
    e = {                                                               -- word with case
      {
        "%u[%l%d]+%f[^%l%d]",
        "%f[%S][%l%d]+%f[^%l%d]",
        "%f[%P][%l%d]+%f[^%l%d]",
        "^[%l%d]+%f[^%l%d]",
      },
      "^().*()$",
    },
    u = require("mini.ai").gen_spec.function_call(),                           -- function call
    U = require("mini.ai").gen_spec.function_call({ name_pattern = "[%w_]" }), -- function call without dot
  },
})
require("mini.comment").setup()
require("mini.move").setup({
  mappings = {
    left       = "",
    right      = "",
    down       = "<A-j>",
    up         = "<A-k>",
    line_left  = "",
    line_right = "",
    line_down  = "<A-j>",
    line_up    = "<A-k>",
  },
})
require("mini.bufremove").setup()
require("mini.cursorword").setup()

-- Mismo fork "material" que usa lualine (via nvim-web-devicons), para que el
-- explorer de snacks (que prioriza mini.icons sobre nvim-web-devicons) muestre
-- los mismos iconos/colores en vez del set por defecto de mini.icons.
vim.pack.add({ "https://github.com/DaikyXendo/nvim-material-icon" })
local devicons = require("nvim-web-devicons")
devicons.setup({ default = true })

-- Traduce la tabla de iconos de nvim-web-devicons (icon/color/name) al
-- formato de mini.icons (glyph/hl), reutilizando los grupos de resaltado
-- "DevIcon<name>" que nvim-web-devicons ya define en su setup().
local function devicons_to_mini(devicon_table)
  local out = {}
  for key, def in pairs(devicon_table) do
    out[key] = { glyph = def.icon, hl = "DevIcon" .. def.name }
  end
  return out
end

-- Color exacto de icons/folder-node.svg en vscode-material-icon-theme
-- (carpeta solida en verde con el logo de Node.js superpuesto). Un glyph de
-- Nerd Font no puede replicar el logo superpuesto, asi que usamos la carpeta
-- solida ("md-folder") con ese mismo verde. Se reaplica en ColorScheme porque
-- `vim.cmd.colorscheme(...)` (init.lua) limpia los highlights definidos antes.
local function set_folder_node_hl()
  vim.api.nvim_set_hl(0, "MiniIconsFolderNode", { fg = "#8bc34a" })
end
set_folder_node_hl()
vim.api.nvim_create_autocmd("ColorScheme", { callback = set_folder_node_hl })

require("mini.icons").setup({
  file = vim.tbl_extend("force", devicons_to_mini(devicons.get_icons_by_filename()), {
    -- No cubiertos todavia por nvim-material-icon.
    [".project"] = { glyph = "󰈮", hl = "MiniIconsGreen" },
    ["angular.json"] = { glyph = "\u{e753}", hl = "MiniIconsRed" },
    ["README.md"] = { glyph = "\u{f15c}", hl = "MiniIconsGrey" },
  }),
  extension = vim.tbl_extend("force", devicons_to_mini(devicons.get_icons_by_extension()), {
    -- No cubiertos todavia por nvim-material-icon.
    ["razor"] = { glyph = "\u{f1fa}", hl = "MiniIconsBlue" },
    ["spec.ts"] = { glyph = "󰙨", hl = "MiniIconsAzure" },
  }),
  directory = {
    ["config"] = { glyph = "󱁿", hl = "MiniIconsYellow" },
    -- El glyph por defecto de mini.icons para node_modules es del set "seti"
    -- (pre Nerd Font v3) y se ve desactualizado.
    ["node_modules"] = { glyph = "\u{f024b}", hl = "MiniIconsFolderNode" },
    -- Carpetas comunes de proyectos web que mini.icons no trae por defecto.
    -- Reutilizan glyphs ya verificados en mini.icons para evitar iconos rotos.
    ["dist"] = { glyph = "\u{f19fc}", hl = "MiniIconsGrey" },
    ["public"] = { glyph = "\u{f19f0}", hl = "MiniIconsYellow" },
    ["assets"] = { glyph = "\u{f024f}", hl = "MiniIconsPurple" },
    ["images"] = { glyph = "\u{f024f}", hl = "MiniIconsPurple" },
    ["img"] = { glyph = "\u{f024f}", hl = "MiniIconsPurple" },
    [".vscode"] = { glyph = "\u{f107f}", hl = "MiniIconsBlue" },
    ["coverage"] = { glyph = "\u{f178a}", hl = "MiniIconsRed" },
    ["vendor"] = { glyph = "\u{f0c82}", hl = "MiniIconsYellow" },
    ["styles"] = { glyph = "\u{f12e3}", hl = "MiniIconsPurple" },
    [".idea"] = { glyph = "\u{f024b}", hl = "MiniIconsGrey" },
  }
})
if not vim.g.vscode then
  -- plugins que no quieres que corran en la integración con VS Code
  require("mini.indentscope").setup({
    symbol = "│",
  })
end
vim.api.nvim_set_hl(0, "MiniIndentscopeSymbolOff", { link = "MiniIndentscopeSymbol" })
require("mini.splitjoin").setup()
require("mini.trailspace").setup()

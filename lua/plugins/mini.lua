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
require("mini.icons").setup({
  file = {
    [".eslintrc.js"] = { glyph = "󰱺", hl = "MiniIconsYellow" },
    [".node-version"] = { glyph = "", hl = "MiniIconsGreen" },
    [".project"] = { glyph = "󰈮", hl = "MiniIconsGreen" },
    [".prettierrc"] = { glyph = "", hl = "MiniIconsPurple" },
    [".yarnrc.yml"] = { glyph = "", hl = "MiniIconsBlue" },
    ["eslint.config.js"] = { glyph = "󰱺", hl = "MiniIconsYellow" },
    ["package.json"] = { glyph = "", hl = "MiniIconsGreen" },
    ["tsconfig.json"] = { glyph = "", hl = "MiniIconsAzure" },
    ["tsconfig.build.json"] = { glyph = "", hl = "MiniIconsAzure" },
    ["yarn.lock"] = { glyph = "", hl = "MiniIconsBlue" },
    ["bun.lock"] = { glyph = "", hl = "MiniIconsGrey" },
    ["README.md"] = { glyph = "", hl = "MiniIconsGrey" },
    ["pom.xml"] = { glyph = "", hl = "MiniIconsRed" },
    ["angular.json"] = { glyph = "", hl = "MiniIconsRed" },
    ["docker-compose.yml"] = { glyph = "", hl = "MiniIconsBlue" },
    ["docker-compose.yaml"] = { glyph = "", hl = "MiniIconsBlue" },
    ["compose.yml"] = { glyph = "", hl = "MiniIconsBlue" },
    ["compose.yaml"] = { glyph = "", hl = "MiniIconsBlue" },
  },
  extension = {
    ["ts"] = { glyph = "", hl = "MiniIconsAzure" },
    ["spec.ts"] = { glyph = "󰙨", hl = "MiniIconsAzure" },
    ["cs"] = { glyph = "", hl = "MiniIconsBlue" },
    ["razor"] = { glyph = "", hl = "MiniIconsBlue" },
    ["cshtml"] = { glyph = "", hl = "MiniIconsBlue" },
    ["js"] = { glyph = "", hl = "MiniIconsYellow" },
    ["java"] = { glyph = "", hl = "MiniIconsRed" },
    ["class"] = { glyph = "", hl = "MiniIconsOrange" },
    ["dart"] = { glyph = "", hl = "MiniIconsBlue" },
    ["css"] = { glyph = "", hl = "MiniIconsPurple" },
    ["sln"] = { glyph = "", hl = "MiniIconsPurple" },
    ["slnx"] = { glyph = "", hl = "MiniIconsPurple" },
    ["csproj"] = { glyph = "", hl = "MiniIconsBlue" },
    ["properties"] = { glyph = "", hl = "MiniIconsGrey" },
  },
  directory = {
    ["config"] = { glyph = "󱁿", hl = "MiniIconsYellow" }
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

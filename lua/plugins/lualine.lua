vim.pack.add({ "https://github.com/nvim-lualine/lualine.nvim" })

require("lualine").setup({
  options = {
    icons_enabled = true,
    theme = "kami",
    component_separators = { left = "", right = "" },
    section_separators = { left = "", right = "" },
    disabled_filetypes = {
      statusline = { "snacks_picker_list", "snacks_picker_input", "snacks_terminal", "snacks_explorer" },
      winbar = { "snacks_picker_list", "snacks_picker_input", "snacks_terminal", "snacks_explorer" },
    },
    ignore_focus = { "snacks_picker_list", "snacks_picker_input", "snacks_terminal", "snacks_explorer" },
    always_divide_middle = true,
    always_show_tabline = true,
    globalstatus = true,
    refresh = {
      statusline = 100,
      tabline = 100,
      winbar = 100,
      events = {
        "WinEnter",
        "BufEnter",
        "BufWritePost",
        "SessionLoadPost",
        "FileChangedShellPost",
        "VimResized",
        "Filetype",
        "CursorMoved",
        "CursorMovedI",
        "ModeChanged",
      },
    },
  },
  sections = {
    lualine_a = {
      {
        "mode",
        fmt = function(str)
          local icon = ""
          if str:match("^TERMINAL") then
            icon = ""
          elseif str:match("^COMMAND") or str == "EX" then
            icon = ""
          end
          return icon .. " " .. str
        end,
      },
    },
    -- lualine_b = { "branch", "diff", "diagnostics" },
    lualine_b = {
      {
        "buffers",
        show_filename_only = true,
        show_bufnr = false,
        mode = 0,
        cond = function()
          local name = vim.api.nvim_buf_get_name(0)
          return name ~= ""
        end,
        symbols = {
          modified = " ●",
          alternate_file = "",
          directory = "",
        },
      },
    },
    lualine_c = {},
    lualine_x = { "diagnostics" },
    lualine_y = { "diff", "branch" },
    -- lualine_y = { "progress", "location" },
    lualine_z = {
      "location",
      -- function()
      --   return "󰥔 " .. os.date("%I:%M")
      -- end,
    },
  },
  inactive_sections = {
    lualine_a = {},
    lualine_b = {},
    lualine_c = { "filename" },
    lualine_x = { "location" },
    lualine_y = {},
    lualine_z = {},
  },
  tabline = {},
  winbar = {},
  inactive_winbar = {},
  extensions = {},
})

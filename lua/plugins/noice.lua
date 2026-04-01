-- plugins/noice.lua
vim.pack.add({
  "https://github.com/folke/noice.nvim",
  "https://github.com/MunifTanjim/nui.nvim", -- required dependency
})

require("noice").setup({
  lsp = {
    override = {
      ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
      ["vim.lsp.util.stylize_markdown"] = true,
      ["cmp.entry.get_documentation"] = true,
    },
  },
  presets = {
    bottom_search = true,        -- classic search bar at the bottom
    command_palette = true,      -- position the cmdline and popupmenu together
    long_message_to_split = true, -- long messages go to a split
    inc_rename = false,
    lsp_doc_border = true,       -- border for hover docs
  },
})

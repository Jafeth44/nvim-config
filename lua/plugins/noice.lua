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
    signature = { enabled = false }, -- disable signature help to avoid conflicts
  },
  routes = {
    {
      filter = {
        event = "msg_show",
        any = {
          { find = "Press any key" },
          { find = "press any key" },
        },
      },
      opts = { skip = true },
    },
    {
      filter = { event = "notify", find = "No information available" },
      opts = { skip = true },
    },
    {
      filter = {
        event = "lsp",
        kind = "progress",
        find = "roslyn"
      },
      opts = { skip = true },
    },
  },
  presets = {
    bottom_search = true,
    command_palette = true,
    long_message_to_split = true,
    inc_rename = false,
    lsp_doc_border = true,
  },
})

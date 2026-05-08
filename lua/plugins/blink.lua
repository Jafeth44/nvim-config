vim.pack.add({ { src = "https://github.com/saghen/blink.cmp", version = "v1" } })

require("blink.cmp").setup({
  keymap = {
    preset = "default",
    ["<Tab>"] = { "accept", "fallback" },
    ["<CR>"] = { "fallback" },
    ["<C-x>"] = { "show", "hide", "fallback" },
    ["<C-k>"] = { "show_signature", "fallback" },
  },
  appearance = {
    use_nvim_cmp_as_default = true,
    nerd_font_variant = "mono",
  },
  completion = {
    documentation = {
      auto_show = true,
      auto_show_delay_ms = 200,
      window = { border = "rounded" },
    },
    list = {
      selection = {
        preselect = true,
      },
    },
    accept = {
      auto_brackets = { enabled = true },
    },
    menu = {
      border = "rounded",
      draw = {
        treesitter = { "lsp" },
      },
    },
    ghost_text = { enabled = false },
  },
  sources = {
    default = { "lsp", "path", "snippets", "buffer" },
    providers = {
      lsp = {
        async = true,
        timeout_ms = 5000,
      },
      snippets = {
        opts = {
          extended_filetypes = {
            razor = { "html", "css", "javascript" },
          },
        },
      },
    },
  },
  signature = {
    enabled = true,
    window = { border = "rounded" },
  },
  fuzzy = {
    implementation = "lua",
  },
})

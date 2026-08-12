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
    per_filetype = {
      tex = { "lsp", "path", "snippets", "buffer", "bibtex" },
      bib = { "lsp", "path", "snippets", "buffer", "bibtex" },
      plaintex = { "lsp", "path", "snippets", "buffer", "bibtex" },
    },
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
      bibtex = {
        name = "bibtex",
        module = "blink-cmp-bibtex",
        opts = {
          files = { vim.fn.expand("~/Documents/_refs/references.bib") },
          search_keys = { "author", "year", "title" },
        }
      }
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

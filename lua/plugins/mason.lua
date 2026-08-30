vim.pack.add({
  "https://github.com/williamboman/mason.nvim",
  "https://github.com/williamboman/mason-lspconfig.nvim",
  "https://github.com/neovim/nvim-lspconfig",
})

require("mason").setup({
  registries = {
    "github:mason-org/mason-registry",
    "github:Crashdummyy/mason-registry",
  },
  ui = {
    border = "rounded",
    icons = {
      package_installed = "✓",
      package_pending = "➜",
      package_uninstalled = "✗",
    },
  },
})

require("mason-lspconfig").setup({
  ensure_installed = {
    "lua_ls",
    "html",
    "cssls",
    "jdtls",
    "texlab"
  },
  automatic_installation = true,
})

-- General LSP keymaps live in the LspAttach autocmd in config/keymaps.lua;
-- this on_attach only handles per-client tweaks.
local on_attach = function(client, buffer)
  if client.name == "jdtls" then
    client.server_capabilities.documentHighlightProvider = false
  end
end

-- Lua
vim.lsp.config("lua_ls", {
  on_attach = on_attach,
  settings = {
    Lua = {
      diagnostics = { globals = { "vim", "Snacks" } },
      workspace = { checkThirdParty = false },
    },
  },
})

-- HTML
vim.lsp.config("html", {
  on_attach = function(client)
    client.server_capabilities.codeLensProvider = nil
  end,
})

-- CSS
vim.lsp.config("cssls", { on_attach = on_attach })

-- C#
vim.lsp.config("omnisharp", { on_attach = on_attach })

-- Java (con soporte de Lombok)
local lombok_jar = vim.fn.expand("~/.local/share/nvim/mason/packages/jdtls/lombok.jar")

vim.lsp.config("jdtls", {
  on_attach = on_attach,
  flags = {
    allow_incremental_sync = true,
    debounce_text_changes = 150,
  },
  cmd = {
    "jdtls",
    "--jvm-arg=-Xms512m",
    "--jvm-arg=-Xmx2g",
    "--jvm-arg=-XX:+UseG1GC",
    "--jvm-arg=-javaagent:" .. lombok_jar, -- ← aquí
  },
})

-- Dart (comes with Flutter SDK, not managed by mason)
vim.lsp.config("dartls", { on_attach = on_attach })

-- Swift (comes with Xcode, not managed by mason)
vim.lsp.config("sourcekit", { on_attach = on_attach })

vim.lsp.enable({
  "lua_ls",
  "html",
  "cssls",
  "roslyn",
  "jdtls",
  "dartls",
  "sourcekit",
  "texlab",
})

vim.lsp.config("vtsls", {
  settings = {
    typescript = {
      suggest = { completeFunctionCalls = true },
    },
    vtsls = {
      enableMoveToFileCodeAction = true,
      autoUseWorkspaceTsdk = true,
    },
  },
})

vim.lsp.enable("vtsls")

-- vim.lsp.config("roslyn", {
--   capabilities = require("blink.cmp").get_lsp_capabilities(),
--   settings = {
--     ["csharp|code_lens"] = {
--       dotnet_enable_references_code_lens = true,
--     },
--   },
-- })

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local bufnr = args.buf
    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, {
      buffer = bufnr,
      desc = "LSP code action",
    })
  end,
})

-- LaTeX
vim.lsp.config("texlab", {
  on_attach = on_attach,
  settings = {
    texlab = {
      build = {
        executable = "latexmk",
        args = { "-lualatex", "-interaction=nonstopmode", "-synctex=1", "-shell-escape", "%f" },
        onSave = false, -- VimTeX's -pvc already handles continuous compilation
        forwardSearchAfter = false,
      },
      forwardSearch = {
        executable = "displayline", -- ships with Skim
        args = { "%l", "%p", "%f" },
      },
      chktex = {
        onOpenAndSave = true,
        onEdit = false,
      },
      diagnosticsDelay = 300,
      latexFormatter = "latexindent",
      bibtexFormatter = "texlab",
    },
  },
})

vim.lsp.config("ltex", {
  on_attach = on_attach,
  filetypes = { "tex", "plaintex", "markdown" },
  cmd_env = {
    JAVA_TOOL_OPTIONS = "-Djdk.xml.totalEntitySizeLimit=0",
  },
  settings = {
    ltex = {
      -- Auto-detects the language per paragraph, so both Spanish and English get checked.
      language = "auto",
    },
  },
})

vim.lsp.enable("ltex")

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
  },
  automatic_installation = true,
})

local on_attach = function(client, buffer)
  if client.name == "jdtls" then
    client.server_capabilities.documentHighlightProvider = false
  end

  local map = vim.keymap.set
  map("n", "gd", vim.lsp.buf.definition, { buffer = buffer, desc = "Go to Definition" })
  map("n", "gr", vim.lsp.buf.references, { buffer = buffer, desc = "References" })
  map("n", "gI", vim.lsp.buf.implementation, { buffer = buffer, desc = "Go to Implementation" })
  map("n", "gy", vim.lsp.buf.type_definition, { buffer = buffer, desc = "Go to Type Definition" })
  map("n", "K", vim.lsp.buf.hover, { buffer = buffer, desc = "Hover" })
  map("n", "<leader>ca", vim.lsp.buf.code_action, { buffer = buffer, desc = "Code Action" })
  map("n", "<leader>cr", vim.lsp.buf.rename, { buffer = buffer, desc = "Rename" })
  map("n", "<leader>cf", vim.lsp.buf.format, { buffer = buffer, desc = "Format" })
  map("n", "]d", vim.diagnostic.goto_next, { buffer = buffer, desc = "Next Diagnostic" })
  map("n", "[d", vim.diagnostic.goto_prev, { buffer = buffer, desc = "Prev Diagnostic" })
  map("n", "<leader>cd", vim.diagnostic.open_float, { buffer = buffer, desc = "Line Diagnostics" })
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

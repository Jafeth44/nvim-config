-- plugins/rust.lua
-- rustaceanvim owns rust-analyzer (don't enable it via lspconfig/mason too).
-- rust-analyzer, rustfmt and clippy come from rustup; the debug adapter is
-- Mason's codelldb, which rustaceanvim auto-detects.
vim.g.rustaceanvim = {
  server = {
    -- Runs after the generic LspAttach keymaps (config/keymaps.lua), so these win.
    on_attach = function(client, bufnr)
      local map = function(mode, lhs, rhs, desc)
        vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
      end
      map("n", "K", function() vim.cmd.RustLsp({ "hover", "actions" }) end, "Hover actions")
      map("n", "<leader>ca", function() vim.cmd.RustLsp("codeAction") end, "Code action (Rust)")
      map("n", "<leader>cd", function() vim.cmd.RustLsp({ "renderDiagnostic", "current" }) end, "Render diagnostic")
      map("n", "<leader>ce", function() vim.cmd.RustLsp({ "explainError", "current" }) end, "Explain error")
      map("n", "<leader>cR", function() vim.cmd.RustLsp("runnables") end, "Runnables")
      map("n", "<leader>ct", function() vim.cmd.RustLsp("testables") end, "Testables")
      map("n", "<leader>cD", function() vim.cmd.RustLsp("debuggables") end, "Debuggables")
      map("n", "<leader>cm", function() vim.cmd.RustLsp("expandMacro") end, "Expand macro")
      map("n", "<leader>cP", function() vim.cmd.RustLsp("parentModule") end, "Parent module")
      map("n", "<leader>co", function() vim.cmd.RustLsp("openCargo") end, "Open Cargo.toml")
      map("n", "<leader>cj", function() vim.cmd.RustLsp("joinLines") end, "Join lines")
      vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
    end,
    default_settings = {
      ["rust-analyzer"] = {
        cargo = { allFeatures = true },
        check = { command = "clippy" },
        procMacro = { enable = true },
      },
    },
  },
}

vim.pack.add({
  "https://github.com/mrcjkb/rustaceanvim",
  { src = "https://github.com/saecki/crates.nvim", version = "stable" },
  "https://github.com/mfussenegger/nvim-dap",
  "https://github.com/nvim-neotest/nvim-nio",
  "https://github.com/rcarriga/nvim-dap-ui",
})

-- Cargo.toml: versions, features, and completion via an in-process LSP
-- (picked up by blink's "lsp" source).
require("crates").setup({
  lsp = {
    enabled = true,
    actions = true,
    completion = true,
    hover = true,
  },
  completion = {
    crates = { enabled = true },
  },
})

-- Debugging (rustaceanvim registers the codelldb adapter/configs itself)
local dap, dapui = require("dap"), require("dapui")
dapui.setup()
dap.listeners.after.event_initialized["dapui_config"] = dapui.open
dap.listeners.before.event_terminated["dapui_config"] = dapui.close
dap.listeners.before.event_exited["dapui_config"] = dapui.close

local map = vim.keymap.set
map("n", "<leader>db", dap.toggle_breakpoint, { desc = "Toggle breakpoint" })
map("n", "<leader>dB", function()
  dap.set_breakpoint(vim.fn.input("Condition: "))
end, { desc = "Conditional breakpoint" })
map("n", "<leader>dc", dap.continue, { desc = "Continue" })
map("n", "<leader>di", dap.step_into, { desc = "Step into" })
map("n", "<leader>do", dap.step_over, { desc = "Step over" })
map("n", "<leader>dO", dap.step_out, { desc = "Step out" })
map("n", "<leader>dr", dap.repl.toggle, { desc = "Toggle REPL" })
map("n", "<leader>dl", dap.run_last, { desc = "Run last" })
map("n", "<leader>dt", dap.terminate, { desc = "Terminate" })
map("n", "<leader>du", dapui.toggle, { desc = "Toggle DAP UI" })
map({ "n", "v" }, "<leader>de", dapui.eval, { desc = "Eval expression" })

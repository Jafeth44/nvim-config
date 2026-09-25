-- ============================================================================
-- KEYMAPS
-- ============================================================================

-- better movement in wrapped text
vim.keymap.set("n", "j", function()
  return vim.v.count == 0 and "gj" or "j"
end, { expr = true, silent = true, desc = "Down (wrap-aware)" })
vim.keymap.set("n", "k", function()
  return vim.v.count == 0 and "gk" or "k"
end, { expr = true, silent = true, desc = "Up (wrap-aware)" })

local map = vim.keymap.set

-- Swap G and gg
map({ "n", "v" }, "G", "gg", { desc = "Go to first line" })
map({ "n", "v" }, "gg", "G", { desc = "Go to last line" })

-- In visual mode, make w/W select to the end of the word instead of
-- jumping to the start of the next one, so "vw" doesn't drag in the
-- trailing whitespace. Doesn't affect "dw"/"cw" (operator-pending mode).
map("v", "w", "e", { desc = "Select to end of word" })
map("v", "W", "E", { desc = "Select to end of WORD" })

-- Explorer
-- Explorer always on the left
map("n", "<leader>e", function()
  Snacks.explorer({ win = { position = "left" } })
end, { desc = "Toggle Explorer" })

map("t", "<leader>e", function()
  Snacks.explorer({ win = { position = "left" } })
end, { desc = "Toggle Explorer" })

map("n", "<leader>E", function()
  Snacks.explorer({ win = { position = "left" } })
end, { desc = "Toggle Explorer" })

map("t", "<leader>E", function()
  Snacks.explorer({ win = { position = "left" } })
end, { desc = "Toggle Explorer" })

-- Terminal always on the bottom
map("n", "<c-/>", function()
  Snacks.terminal(nil, { win = { position = "bottom", wo = { winbar = "> Terminal" } } })
end, { desc = "Toggle Terminal" })

map("t", "<c-/>", function()
  Snacks.terminal(nil, { win = { position = "bottom", wo = { winbar = "> Terminal" } } })
end, { desc = "Toggle Terminal" })

-- Picker
map("n", "<leader><space>", function()
  Snacks.picker.smart()
end, { desc = "Smart Find Files" })
map("n", "<leader>,", function()
  Snacks.picker.buffers()
end, { desc = "Buffers" })
map("n", "<leader>/", function()
  Snacks.picker.grep()
end, { desc = "Grep" })

-- Notifier
map("n", "<leader>n", function()
  Snacks.notifier.show_history()
end, { desc = "Notification History" })
map("n", "<leader>un", function()
  Snacks.notifier.hide()
end, { desc = "Dismiss All" })

-- Buffers
map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Prev Buffer" })

map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next Buffer" })

map("n", "<leader>bd", function()
  Snacks.bufdelete()
end, { desc = "Delete Buffer" })

-- Git browse
map({ "n", "v" }, "<leader>gB", function()
  Snacks.gitbrowse()
end, { desc = "Git Browse" })

-- Word references
map("n", "]]", function()
  Snacks.words.jump(vim.v.count1)
end, { desc = "Next Reference" })
map("n", "[[", function()
  Snacks.words.jump(-vim.v.count1)
end, { desc = "Prev Reference" })

-- Exit
-- Ask what to do when there are unsaved buffers instead of erroring out
-- with E37 ("No write since last change") when closing several files at
-- once.
map("n", "<leader>qq", function()
  local modified = vim.tbl_filter(function(buf)
    return vim.api.nvim_buf_is_loaded(buf) and vim.bo[buf].modified
  end, vim.api.nvim_list_bufs())

  if #modified == 0 then
    vim.cmd("qa")
    return
  end

  local choice = vim.fn.confirm(
    string.format("%d buffer(s) have unsaved changes.", #modified),
    "&Save all and quit\n&Discard changes and quit\n&Cancel",
    3
  )

  if choice == 1 then
    vim.cmd("wa")
    vim.cmd("qa")
  elseif choice == 2 then
    vim.cmd("qa!")
  end
  -- choice == 3 (or Esc/0): cancel, do nothing
end, { desc = "Quit All" })

-- Session (persistence.nvim)
map("n", "<leader>qs", function()
  require("persistence").load()
end, { desc = "Restore Session" })
map("n", "<leader>ql", function()
  require("persistence").load({ last = true })
end, { desc = "Restore Last Session" })
map("n", "<leader>qd", function()
  require("persistence").stop()
end, { desc = "Don't Save Session on Exit" })

map("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Move to down window" })
map("n", "<C-k>", "<C-w>k", { desc = "Move to up window" })
map("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })

map("t", "<C-h>", "<C-\\><C-n><C-w>h", { desc = "Move to left window" })
map("t", "<C-j>", "<C-\\><C-n><C-w>j", { desc = "Move to down window" })
map("t", "<C-k>", "<C-\\><C-n><C-w>k", { desc = "Move to up window" })
map("t", "<C-l>", "<C-\\><C-n><C-w>l", { desc = "Move to right window" })

-- Window management
map("n", "<leader>wd", "<C-w>c", { desc = "Delete Window" })
map("n", "<leader>ws", "<C-w>s", { desc = "Split Window Below" })
map("n", "<leader>wv", "<C-w>v", { desc = "Split Window Right" })
map("n", "<leader>wo", "<C-w>o", { desc = "Close Other Windows" })
map("n", "<leader>w=", "<C-w>=", { desc = "Equalize Windows" })

-- Resize
map("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Increase Height" })
map("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Decrease Height" })
map("n", "<C-Left>", "<cmd>vertical resize -2<cr>", { desc = "Decrease Width" })
map("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase Width" })

-- Escape from insert with jk
map("i", "jk", "<Esc>", { desc = "Escape insert" })
map("v", "jk", "<Esc>", { desc = "Escape insert" })
map("i", "JK", "<Esc>", { desc = "Escape insert" })
map("v", "JK", "<Esc>", { desc = "Escape insert" })

-- Move in insert mode
map("i", "<C-h>", "<Left>", { desc = "Move left" })
map("i", "<C-l>", "<Right>", { desc = "Move right" })
map("i", "<C-j>", "<Down>", { desc = "Move down" })
map("i", "<C-k>", "<Up>", { desc = "Move up" })

-- Word movement
map("i", "<C-b>", "<C-o>b") -- back a word
map("i", "<C-w>", "<C-o>w") -- forward a word

-- Line movement
map("i", "<C-a>", "<C-o>^") -- start of line
map("i", "<C-e>", "<C-o>$") -- end of line

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local bufnr = args.buf
    local map = function(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
    end

    -- Code actions
    vim.keymap.set("n", "<leader>ca", function()
      vim.lsp.buf.code_action({
        context = {
          only = { "quickfix", "refactor", "source" },
          triggerKind = 2, -- 1 = invoked, 2 = automatic (context-aware)
        },
      })
    end, { desc = "Code action" })

    map("v", "<leader>ca", vim.lsp.buf.code_action, "Code action (range)")

    -- Rename
    map("n", "<leader>cr", vim.lsp.buf.rename, "Rename symbol")

    -- Diagnostics
    map("n", "<leader>cd", vim.diagnostic.open_float, "Line diagnostics")
    map("n", "[d", vim.diagnostic.goto_prev, "Prev diagnostic")
    map("n", "]d", vim.diagnostic.goto_next, "Next diagnostic")

    -- Navigation
    map("n", "gd", vim.lsp.buf.definition, "Go to definition")
    map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
    map("n", "gr", vim.lsp.buf.references, "References")
    map("n", "gi", vim.lsp.buf.implementation, "Go to implementation")
    map("n", "gI", vim.lsp.buf.implementation, "Go to implementation")
    map("n", "gy", vim.lsp.buf.type_definition, "Go to type definition")

    -- Hover / signature
    map("n", "K", vim.lsp.buf.hover, "Hover docs")
    map("n", "gK", vim.lsp.buf.signature_help, "Signature help")

    -- Format: <leader>cf is bound globally in plugins/conform.lua, which
    -- routes through conform's per-filetype formatters with LSP fallback.
  end,
})

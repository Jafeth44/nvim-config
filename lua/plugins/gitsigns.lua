-- plugins/gitsigns.lua
vim.pack.add({ "https://github.com/lewis6991/gitsigns.nvim" })

require("gitsigns").setup({
  signs = {
    add          = { text = "▎" },
    change       = { text = "▎" },
    delete       = { text = "" },
    topdelete    = { text = "" },
    changedelete = { text = "▎" },
    untracked    = { text = "▎" },
  },
  on_attach = function(buffer)
    local map = vim.keymap.set

    -- Navigation
    map("n", "]h", function() require("gitsigns").next_hunk() end, { buffer = buffer, desc = "Next Hunk" })
    map("n", "[h", function() require("gitsigns").prev_hunk() end, { buffer = buffer, desc = "Prev Hunk" })

    -- Actions
    map("n", "<leader>gs", function() require("gitsigns").stage_hunk() end,   { buffer = buffer, desc = "Stage Hunk" })
    map("n", "<leader>gr", function() require("gitsigns").reset_hunk() end,   { buffer = buffer, desc = "Reset Hunk" })
    map("n", "<leader>gS", function() require("gitsigns").stage_buffer() end, { buffer = buffer, desc = "Stage Buffer" })
    map("n", "<leader>gR", function() require("gitsigns").reset_buffer() end, { buffer = buffer, desc = "Reset Buffer" })
    map("n", "<leader>gp", function() require("gitsigns").preview_hunk() end, { buffer = buffer, desc = "Preview Hunk" })
    map("n", "<leader>gb", function() require("gitsigns").blame_line() end,   { buffer = buffer, desc = "Blame Line" })
    map("n", "<leader>gd", function() require("gitsigns").diffthis() end,     { buffer = buffer, desc = "Diff This" })

    -- Text object
    map({ "o", "x" }, "ih", ":<C-U>Gitsigns select_hunk<CR>", { buffer = buffer, desc = "Select Hunk" })
  end,
})

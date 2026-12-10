-- plugins/persistence.lua
-- Session persistence: auto-saves session on exit, restore it manually.
vim.pack.add({ "https://github.com/folke/persistence.nvim" })

-- Close the snacks explorer before persistence.nvim's own VimLeavePre
-- handler runs `mksession`: it's a picker window, and mksession has no idea
-- how to restore it, so it comes back as an empty split on
-- `:PersistenceLoad`.
--
-- Must be its own top-level VimLeavePre autocmd, registered BEFORE
-- `persistence.setup()` below so it runs first (same-event autocmds run in
-- registration order). And the windows must be closed with a raw
-- `nvim_win_close`, not `Picker:close()`/`Win:close()`: during VimLeavePre
-- those hit an internal snacks.nvim guard that defers the actual close via
-- `vim.schedule`, which only runs *after* `mksession` already saved the
-- stale layout.
vim.api.nvim_create_autocmd("VimLeavePre", {
  callback = function()
    for _, picker in ipairs(Snacks.picker.get({ source = "explorer" })) do
      local wins = {}
      for _, w in pairs(picker.layout.wins or {}) do
        if w.win then table.insert(wins, w.win) end
      end
      for _, w in pairs(picker.layout.box_wins or {}) do
        if w.win then table.insert(wins, w.win) end
      end
      for _, win in ipairs(wins) do
        pcall(vim.api.nvim_win_close, win, true)
      end
    end
  end,
})

require("persistence").setup({
  -- don't restore terminal/quickfix/scratch buffers
  options = { "buffers", "curdir", "tabpages", "winsize", "help", "globals", "skiprtp", "folds" },
})

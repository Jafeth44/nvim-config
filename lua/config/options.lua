vim.api.nvim_create_autocmd("FileType", {
  pattern = { "snacks_picker_list", "snacks_picker_input", "snacks_terminal", "snacks_explorer" },
  callback = function()
    vim.opt_local.winbar = ""
    vim.opt_local.statusline = " "
  end,
})


vim.api.nvim_create_autocmd("QuitPre", {
  callback = function()
    local wins = vim.api.nvim_list_wins()
    for _, win in ipairs(wins) do
      local buf = vim.api.nvim_win_get_buf(win)
      local ft = vim.bo[buf].filetype
      if ft:match("^snacks_") then
        vim.api.nvim_win_close(win, true)
      end
    end
  end,
})

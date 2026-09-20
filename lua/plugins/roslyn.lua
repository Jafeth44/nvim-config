vim.pack.add({ "https://github.com/seblj/roslyn.nvim" })

require("roslyn").setup({
  filewatching = "auto",
  extensions = {
    razor = {
      enabled = true,
    },
  },
})

-- roslyn.nvim (as of commit bf1bd4e, 2026-09-10, PR #384) hardcodes
-- --daemon-mode in its cmd, but the Mason-installed roslyn-language-server
-- (v5.12.0-1.26428.1) only recognizes --daemon (see `roslyn-language-server
-- --help`), so the server exits immediately with "Unrecognized command or
-- argument '--daemon-mode'." Override cmd here (same shape, flag dropped)
-- rather than patching the vendored plugin file, so this survives plugin
-- updates. Remove this override once upstream fixes the flag mismatch.
vim.lsp.config("roslyn", {
  capabilities = require("blink.cmp").get_lsp_capabilities(),
  cmd = {
    require("roslyn.utils").get_roslyn_lsp_path(),
    "--stdio",
    "--clientProcessId",
    tostring(vim.uv.os_getpid()),
  },
})

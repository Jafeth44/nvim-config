-- lua/plugins/symbol-usage.lua
vim.pack.add({ "https://github.com/Wansmer/symbol-usage.nvim" })

require("symbol-usage").setup({
  vt_position = "above",
  text_format = function(symbol)
    local fragments = {}
    if symbol.references then
      local usage = symbol.references <= 1 and "referencia" or "referencias"
      local num = symbol.references == 0 and "0" or symbol.references
      table.insert(fragments, num .. " " .. usage)
    end
    return table.concat(fragments, ", ")
  end,
  references = { enabled = true, include_declaration = false },
  definition = { enabled = false },
  implementation = { enabled = false },
  kinds = {
    vim.lsp.protocol.SymbolKind.Class,
    vim.lsp.protocol.SymbolKind.Method,
    vim.lsp.protocol.SymbolKind.Function,
    vim.lsp.protocol.SymbolKind.Property,
    vim.lsp.protocol.SymbolKind.Field,
    vim.lsp.protocol.SymbolKind.Constructor,
    vim.lsp.protocol.SymbolKind.Interface,
  },
})

-- VS Code 2026 Dark — Neovim colorscheme
-- Ported from Microsoft's actual 2026 Dark theme JSON (dark_modern base)
--
-- Installation:
--   Place this file at: ~/.config/nvim/colors/vscode2026.lua
--   Then run:          :colorscheme vscode2026

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end

vim.g.colors_name   = "vscode2026"
vim.o.background    = "dark"
vim.o.termguicolors = true

-- ── Palette ────────────────────────────────────────────────────────────────
-- Backgrounds (layered) — from editor.background, sideBar.background, etc.
local bg0           = "#191A1B" -- sidebar / panels / floating
local bg1           = "#121314" -- editor background
local bg2           = "#202122" -- popups / widgets / suggest
local bg3           = "#242526" -- hover / line highlight
local bg4           = "#1e3040" -- selection (accent blue blended on bg1)

-- Foregrounds — from editor.foreground, descriptionForeground, etc.
local fg0           = "#BBBEBF" -- primary text
local fg1           = "#8C8C8C" -- muted / secondary
local fg2           = "#858889" -- line numbers, placeholders
local fg3           = "#545657" -- borders, indent guides, very faint

-- Token colors — from tokenColors[] in 2026-dark.json
local purple        = "#d2a8ff" -- entity.name.function
local blue          = "#79c0ff" -- constant, support, meta.property-name
local offwhite      = "#d8e2ed" -- variable.parameter, variable.other, plain body
local cyan          = "#7ee787" -- entity.name.tag, support.class.component
local green         = "#7ee787" -- markup.quote, regexp escape
local yellow        = "#ffa657" -- entity.name, variable (types/names)
local orange        = "#ff7b72" -- keyword, storage, constant.other.placeholder
local altorange     = "#ffc885" -- keyword, storage, constant.other.placeholder
local red           = "#ffa198" -- invalid.*
local babygreen     = "#63d6c1" -- string (the 2026 theme uses light blue for strings)
-- Special
local accent        = "#3994BC" -- focus border, badge, active borders
local linehl        = "#242526" -- editor.lineHighlightBackground
local cursor        = "#BBBEBF" -- editorCursor.foreground
local graypurple    = "#a5b6f2" -- custom: classes / types / interfaces

-- ── Utility ────────────────────────────────────────────────────────────────
local function hi(name, opts)
  vim.api.nvim_set_hl(0, name, opts)
end

-- ── Editor Chrome ──────────────────────────────────────────────────────────
hi("Normal", { fg = fg0 })      -- transparent background
hi("NormalNC", { fg = fg0 })    -- transparent background
hi("NormalFloat", { fg = fg0 }) -- transparent background
hi("FloatBorder", { fg = fg0 }) -- transparent background
hi("FloatTitle", { fg = fg1 })


-- YankFlash
hi("YankFlash", { fg = "#121314", bg = "#ffa657" })

hi("LineNr", { fg = fg1 })
hi("LineNrAbove", { fg = fg2 })
hi("LineNrBelow", { fg = fg2 })
hi("CursorLine", { bg = bg4 })
hi("CursorLineNr", { fg = fg0, bold = true })
hi("SignColumn", {})
hi("FoldColumn", { fg = fg1 })
hi("Folded", { fg = fg1 })

hi("ColorColumn", { bg = bg3 })
hi("Conceal", { fg = fg1 })
hi("NonText", { fg = fg3 })
hi("SpecialKey", { fg = fg3 })
hi("Whitespace", { fg = fg3 })

-- ── Cursor ─────────────────────────────────────────────────────────────────
hi("Cursor", { fg = bg1, bg = cursor })
hi("CursorIM", { fg = bg1, bg = cursor })
hi("TermCursor", { fg = bg1, bg = cursor })
hi("lCursor", { fg = bg1, bg = cursor })

-- ── Selection / Search ─────────────────────────────────────────────────────
hi("Visual", { bg = "#1e3d4f" })    -- #276782 @ ~38% on bg1
hi("VisualNOS", { bg = "#192f3d" }) -- #276782 @ ~25% on bg1
hi("Search", { fg = bg1, bg = babygreen })
hi("CurSearch", { fg = bg1, bg = babygreen, bold = true })
hi("IncSearch", { fg = bg1, bg = babygreen, bold = true })
hi("Substitute", { fg = bg1, bg = orange })

-- ── Split / Status ─────────────────────────────────────────────────────────
hi("StatusLine", { fg = fg0, bg = bg0 })
hi("StatusLineNC", { fg = fg1, bg = bg0 })
hi("VertSplit", { fg = fg3, bg = bg1 })
hi("WinSeparator", { fg = fg3, bg = bg1 })
hi("TabLine", { fg = fg1, bg = bg0 })
hi("TabLineSel", { fg = fg0, bg = bg1, bold = true })
hi("TabLineFill", { bg = bg0 })
hi("WinBar", { fg = fg1, bg = bg1 })
hi("WinBarNC", { fg = fg1, bg = bg0 })

-- ── Popups / Menus ─────────────────────────────────────────────────────────
hi("Pmenu", { fg = fg0, bg = bg2 })
hi("PmenuSel", { fg = fg0, bg = "#1e3040" })
hi("PmenuSbar", { bg = bg0 })
hi("PmenuThumb", { bg = fg1 })
hi("PmenuKind", { fg = blue, bg = bg2 })
hi("PmenuKindSel", { fg = blue, bg = "#1e3040" })
hi("PmenuExtra", { fg = fg1, bg = bg2 })
hi("PmenuExtraSel", { fg = fg1, bg = "#1e3040" })
hi("WildMenu", { fg = fg0, bg = "#1e3040" })

-- ── Messages ───────────────────────────────────────────────────────────────
hi("MsgArea", { fg = fg0 })
hi("ModeMsg", { fg = fg0, bold = true })
hi("MoreMsg", { fg = accent })
hi("Question", { fg = accent })
hi("WarningMsg", { fg = "#e5ba7d" })
hi("ErrorMsg", { fg = "#f48771" })

-- ── Diff ───────────────────────────────────────────────────────────────────
hi("DiffAdd", { fg = cyan, bg = "#1a2e1e" })               -- #347d39 @ 15% on bg1
hi("DiffChange", { fg = blue, bg = "#1e1e2e" })
hi("DiffDelete", { fg = orange, bg = "#2b1a19" })          -- #c93c37 @ 15% on bg1
hi("DiffText", { fg = blue, bg = "#243d26", bold = true }) -- #57ab5a @ 30% on bg1
hi("Added", { fg = "#72C892" })
hi("Changed", { fg = blue })
hi("Removed", { fg = "#F28772" })

-- ── Diagnostics ────────────────────────────────────────────────────────────
hi("DiagnosticError", { fg = "#f48771" })
hi("DiagnosticWarn", { fg = "#e5ba7d" })
hi("DiagnosticInfo", { fg = accent })
hi("DiagnosticHint", { fg = fg1 })
hi("DiagnosticOk", { fg = "#72C892" })
hi("DiagnosticUnderlineError", { undercurl = true, sp = "#f48771" })
hi("DiagnosticUnderlineWarn", { undercurl = true, sp = "#e5ba7d" })
hi("DiagnosticUnderlineInfo", { undercurl = true, sp = accent })
hi("DiagnosticUnderlineHint", { undercurl = true, sp = fg1 })
hi("DiagnosticVirtualTextError", { fg = "#f48771", bg = "#3A1D1D" })
hi("DiagnosticVirtualTextWarn", { fg = "#e5ba7d", bg = "#352A05" })
hi("DiagnosticVirtualTextInfo", { fg = accent, bg = "#1E3A47" })
hi("DiagnosticVirtualTextHint", { fg = fg1 })
hi("DiagnosticSignError", { fg = "#f48771" })
hi("DiagnosticSignWarn", { fg = "#e5ba7d" })
hi("DiagnosticSignInfo", { fg = accent })
hi("DiagnosticSignHint", { fg = fg1 })

-- ── Spelling ───────────────────────────────────────────────────────────────
hi("SpellBad", { undercurl = true, sp = "#f48771" })
hi("SpellCap", { undercurl = true, sp = blue })
hi("SpellLocal", { undercurl = true, sp = cyan })
hi("SpellRare", { undercurl = true, sp = babygreen })

-- ── Syntax — Base ──────────────────────────────────────────────────────────
hi("Comment", { fg = "#8b949e", italic = true })
hi("Constant", { fg = blue })
hi("String", { fg = babygreen }) -- #a5d6ff light blue (2026 uses blue for strings)
hi("Character", { fg = babygreen })
hi("Number", { fg = yellow })
hi("Boolean", { fg = orange, bold = true, italic = true })
hi("Float", { fg = yellow })

hi("Identifier", { fg = offwhite })
hi("Function", { fg = purple })

hi("Statement", { fg = orange, bold = true, italic = true })
hi("Conditional", { fg = orange, bold = true, italic = true })
hi("Repeat", { fg = orange, bold = true, italic = true })
hi("Label", { fg = orange, bold = true, italic = true })
hi("Operator", { fg = fg0 })
hi("Keyword", { fg = orange, bold = true, italic = true })
hi("Exception", { fg = orange, bold = true, italic = true })

hi("PreProc", { fg = orange, bold = true, italic = true })
hi("Include", { fg = offwhite }) -- storage.modifier.import → plain
hi("Define", { fg = orange, bold = true, italic = true })
hi("Macro", { fg = orange, bold = true, italic = true })
hi("PreCondit", { fg = orange, bold = true, italic = true })

hi("Type", { fg = graypurple })
hi("StorageClass", { fg = orange, bold = true, italic = true })
hi("Structure", { fg = graypurple })
hi("Typedef", { fg = graypurple })

hi("Special", { fg = green })
hi("SpecialChar", { fg = green })
hi("Tag", { fg = cyan })
hi("Delimiter", { fg = fg1 })
hi("SpecialComment", { fg = "#8b949e", italic = true })
hi("Debug", { fg = "#f48771" })

hi("Underlined", { underline = true })
hi("Ignore", { fg = fg3 })
hi("Error", { fg = "#f48771", bold = true })
hi("Todo", { fg = bg1, bg = "#e5ba7d", bold = true })

-- ── Treesitter ─────────────────────────────────────────────────────────────
hi("@variable", { fg = offwhite })         -- off-white, same as plain body text
hi("@variable.builtin", { fg = blue })     -- variable.language → 79c0ff
hi("@variable.parameter", { fg = yellow }) -- variable.parameter.function → c9d1d9
hi("@variable.parameter.builtin", { fg = blue })
hi("@variable.member", { fg = offwhite })  -- meta.object.member → c9d1d9

hi("@constant", { fg = blue })             -- constant → 79c0ff
hi("@constant.builtin", { fg = blue })
hi("@constant.macro", { fg = orange })

hi("@module", { fg = offwhite })
hi("@module.builtin", { fg = blue })
hi("@label", { fg = orange })

hi("@string", { fg = babygreen }) -- string → a5d6ff
hi("@string.documentation", { fg = "#8b949e", italic = true })
hi("@string.regexp", { fg = babygreen })
hi("@string.escape", { fg = cyan, bold = true }) -- string.regexp escape → 7ee787
hi("@string.special", { fg = cyan })
hi("@string.special.symbol", { fg = cyan })
hi("@string.special.url", { fg = babygreen, underline = true })

hi("@character", { fg = babygreen })
hi("@character.special", { fg = cyan })
hi("@boolean", { fg = orange, bold = true, italic = true })
hi("@number", { fg = yellow })
hi("@number.float", { fg = yellow })

hi("@type", { fg = graypurple })
hi("@type.builtin", { fg = orange, bold = true, italic = true })
hi("@type.definition", { fg = graypurple })
hi("@type.qualifier", { fg = orange, bold = true, italic = true })

hi("@attribute", { fg = graypurple })
hi("@attribute.builtin", { fg = graypurple })
hi("@property", { fg = blue })   -- meta.property-name → 79c0ff

hi("@function", { fg = purple }) -- entity.name.function → d2a8ff
hi("@function.builtin", { fg = purple })
hi("@function.call", { fg = purple })
hi("@function.macro", { fg = orange, bold = true, italic = true })
hi("@function.method", { fg = purple })
hi("@function.method.call", { fg = purple })

hi("@constructor", { fg = graypurple })

hi("@operator", { fg = fg0 })
hi("@keyword", { fg = orange, bold = true, italic = true })
hi("@keyword.coroutine", { fg = orange, bold = true, italic = true })
hi("@keyword.function", { fg = orange, bold = true, italic = true })
hi("@keyword.operator", { fg = orange, bold = true, italic = true })
hi("@keyword.import", { fg = orange, bold = true, italic = true })
hi("@keyword.type", { fg = orange, bold = true, italic = true })
hi("@keyword.modifier", { fg = orange, bold = true, italic = true })
hi("@keyword.repeat", { fg = orange, bold = true, italic = true })
hi("@keyword.return", { fg = orange, bold = true, italic = true })
hi("@keyword.debug", { fg = "#f48771", bold = true, italic = true })
hi("@keyword.exception", { fg = orange, bold = true, italic = true })
hi("@keyword.conditional", { fg = orange, bold = true, italic = true })
hi("@keyword.conditional.ternary", { fg = orange, bold = true, italic = true })
hi("@keyword.directive", { fg = orange, bold = true, italic = true })
hi("@keyword.directive.define", { fg = orange, bold = true, italic = true })

hi("@punctuation.delimiter", { fg = offwhite })
hi("@punctuation.bracket", { fg = offwhite })
hi("@punctuation.special", { fg = orange }) -- punctuation.section.embedded

hi("@comment", { fg = "#8b949e", italic = true })
hi("@comment.documentation", { fg = "#8b949e", italic = true })
hi("@comment.error", { fg = "#f48771", bold = true })
hi("@comment.warning", { fg = "#e5ba7d", bold = true })
hi("@comment.todo", { fg = bg1, bg = "#e5ba7d", bold = true })
hi("@comment.note", { fg = accent, bold = true })

hi("@markup.strong", { bold = true })
hi("@markup.italic", { italic = true })
hi("@markup.strikethrough", { strikethrough = true })
hi("@markup.underline", { underline = true })
hi("@markup.heading", { fg = blue, bold = true })
hi("@markup.quote", { fg = cyan, italic = true })
hi("@markup.math", { fg = blue })
hi("@markup.link", { fg = babygreen, underline = true })
hi("@markup.link.label", { fg = blue })
hi("@markup.link.url", { fg = babygreen, underline = true })
hi("@markup.raw", { fg = blue })
hi("@markup.list", { fg = yellow })
hi("@markup.list.checked", { fg = cyan })
hi("@markup.list.unchecked", { fg = fg1 })

hi("@diff.plus", { fg = "#72C892" })
hi("@diff.minus", { fg = "#F28772" })
hi("@diff.delta", { fg = blue })

hi("@tag", { fg = cyan }) -- entity.name.tag → 7ee787
hi("@tag.builtin", { fg = cyan })
hi("@tag.attribute", { fg = yellow })
hi("@tag.delimiter", { fg = fg1 })

-- ── LSP Semantic Tokens ────────────────────────────────────────────────────
hi("@lsp.type.class", { fg = graypurple })
hi("@lsp.typemod.variable.defaultLibrary.typescript", { fg = graypurple, italic = false })
hi("@lsp.type.comment", { fg = "#8b949e", italic = true })
hi("@lsp.type.decorator", { fg = graypurple })
hi("@lsp.type.enum", { fg = graypurple })
hi("@lsp.type.enumMember", { fg = blue })
hi("@lsp.type.function", { fg = purple })
hi("@lsp.type.interface", { fg = graypurple })
hi("@lsp.type.keyword", { fg = orange, bold = true, italic = true })
hi("@lsp.type.macro", { fg = orange, bold = true, italic = true })
hi("@lsp.type.method", { fg = purple })
hi("@lsp.type.modifier", { fg = orange, bold = true, italic = true })
hi("@lsp.type.controlKeyword.razor", { fg = orange, bold = true, italic = true })
hi("@lsp.type.namespace", { fg = offwhite })
hi("@lsp.type.number", { fg = yellow })
hi("@lsp.type.operator", { fg = altorange, italic = true })
hi("@lsp.type.parameter", { fg = yellow })
hi("@lsp.type.property", { fg = blue })
hi("@lsp.type.regexp", { fg = babygreen })
hi("@lsp.type.string", { fg = babygreen })
hi("@lsp.type.struct", { fg = graypurple })
hi("@lsp.type.type", { fg = graypurple })
hi("@lsp.type.typeParameter", { fg = graypurple })
hi("@lsp.type.variable", { fg = offwhite })

hi("@lsp.mod.deprecated", { strikethrough = true })
hi("@lsp.mod.readonly", { fg = blue })
hi("@lsp.mod.static", { fg = blue, italic = true })

-- ── Indent guides ──────────────────────────────────────────────────────────
hi("IndentBlanklineChar", { fg = fg3 })
hi("IndentBlanklineContextChar", { fg = fg1 })
hi("IblIndent", { fg = fg3 })
hi("IblScope", { fg = fg1 })

-- ── Telescope ──────────────────────────────────────────────────────────────
hi("TelescopeNormal", { fg = fg0, bg = bg2 })
hi("TelescopeBorder", { fg = fg3, bg = bg2 })
hi("TelescopeTitle", { fg = accent, bold = true })
hi("TelescopeMatching", { fg = purple, bold = true })
hi("TelescopeSelection", { fg = fg0, bg = "#1e3040" })
hi("TelescopeSelectionCaret", { fg = accent, bg = "#1e3040" })
hi("TelescopePromptNormal", { fg = fg0, bg = bg0 })
hi("TelescopePromptBorder", { fg = fg3, bg = bg0 })
hi("TelescopePromptTitle", { fg = accent, bold = true })
hi("TelescopePromptPrefix", { fg = accent })
hi("TelescopeResultsNormal", { fg = fg0, bg = bg2 })
hi("TelescopeResultsBorder", { fg = fg3, bg = bg2 })
hi("TelescopePreviewNormal", { fg = fg0, bg = bg1 })
hi("TelescopePreviewBorder", { fg = fg3, bg = bg1 })

-- ── Snacks / Blink / Mini ──────────────────────────────────────────────────
hi("BlinkCmpLabel", { fg = fg0 })
hi("BlinkCmpLabelMatch", { fg = purple, bold = true })
hi("BlinkCmpKind", { fg = accent })
hi("BlinkCmpScrollBarThumb", { bg = fg1 })
hi("BlinkCmpScrollBarGutter", { bg = bg0 })
hi("BlinkCmpMenuSelection", { bg = "#1e3040" })
hi("BlinkCmpMenu", { fg = fg0 })
hi("BlinkCmpMenuBorder", { fg = blue })
hi("BlinkCmpDoc", { fg = fg0 })
hi("BlinkCmpDocBorder", { fg = blue })
hi("BlinkCmpSignatureHelp", { fg = fg0 })
hi("BlinkCmpSignatureHelpBorder", { fg = blue })

hi("MiniStatuslineModeNormal", { fg = bg1, bg = accent, bold = true })
hi("MiniStatuslineModeInsert", { fg = bg1, bg = cyan, bold = true })
hi("MiniStatuslineModeVisual", { fg = bg1, bg = purple, bold = true })
hi("MiniStatuslineModeReplace", { fg = bg1, bg = "#f48771", bold = true })
hi("MiniStatuslineModeCommand", { fg = bg1, bg = "#e5ba7d", bold = true })
hi("MiniStatuslineFilename", { fg = fg1, bg = bg0 })
hi("MiniStatuslineFileinfo", { fg = fg1, bg = bg0 })
hi("MiniStatuslineInactive", { fg = fg1, bg = bg0 })

hi("MiniTablineCurrent", { fg = fg0, bg = bg1, bold = true })
hi("MiniTablineVisible", { fg = fg1, bg = bg0 })
hi("MiniTablineHidden", { fg = fg1, bg = bg0 })
hi("MiniTablineModifiedCurrent", { fg = "#e5ba7d", bg = bg1, bold = true })
hi("MiniTablineModifiedVisible", { fg = "#e5ba7d", bg = bg0 })
hi("MiniTablineModifiedHidden", { fg = fg1, bg = bg0 })

local miniAzure  = "#79c0ff"
local miniBlue   = "#377EF7"
local miniCyan   = "#63d6c1"
local miniGreen  = "#7ee787"
local miniGrey   = "#d8e2ed"
local miniOrange = "#ffa657"
local miniPurple = "#d2a8ff"
local miniRed    = "#ff7b72"
local miniYellow = "#e5ba7d"

hi("MiniIconsAzure", { fg = miniAzure })
hi("MiniIconsBlue", { fg = miniBlue })
hi("MiniIconsCyan", { fg = miniCyan })
hi("MiniIconsGreen", { fg = miniGreen })
hi("MiniIconsGrey", { fg = miniGrey })
hi("MiniIconsOrange", { fg = miniOrange })
hi("MiniIconsPurple", { fg = miniPurple })
hi("MiniIconsRed", { fg = miniRed })
hi("MiniIconsYellow", { fg = miniYellow })

hi("MiniCursorword", { underline = true })
hi("MiniCursorwordCurrent", { underline = true })

hi("MiniIndentscopeSymbol", { fg = blue })

-- ── Git Signs ──────────────────────────────────────────────────────────────
hi("GitSignsAdd", { fg = "#72C892" })
hi("GitSignsChange", { fg = "#6ab890" })
hi("GitSignsDelete", { fg = "#F28772" })
hi("GitSignsAddNr", { fg = "#72C892" })
hi("GitSignsChangeNr", { fg = "#6ab890" })
hi("GitSignsDeleteNr", { fg = "#F28772" })
hi("GitSignsAddLn", { bg = "#1a2e1e" })
hi("GitSignsChangeLn", { bg = "#243d26" })

-- ── Which-key ──────────────────────────────────────────────────────────────
hi("WhichKey", { fg = accent })
hi("WhichKeyGroup", { fg = yellow })
hi("WhichKeyDesc", { fg = fg0 })
hi("WhichKeySeparator", { fg = fg3 })
hi("WhichKeyFloat", {})
hi("WhichKeyBorder", { fg = blue })

-- ── Snacks explorer ────────────────────────────────────────────────────
hi("SnacksExplorerNormal", { fg = fg0 })
hi("SnacksExplorerWinBar", { fg = fg1 })
hi("SnacksExplorerFileName", { fg = fg0 })
hi("SnacksExplorerDir", { fg = accent })
hi("SnacksExplorerDirOpen", { fg = accent })
hi("SnacksExplorerGitAdded", { fg = "#72C892" })
hi("SnacksExplorerGitModified", { fg = "#e5ba7d" })
hi("SnacksExplorerGitDeleted", { fg = "#F28772" })
hi("SnacksExplorerGitIgnored", { fg = fg1 })
hi("SnacksExplorerGitUntracked", { fg = "#72C892" })

-- ── Notify / Snacks notifs ─────────────────────────────────────────────────
hi("NotifyERRORTitle", { fg = "#f48771" })
hi("NotifyWARNTitle", { fg = "#e5ba7d" })
hi("NotifyINFOTitle", { fg = accent })
hi("NotifyDEBUGTitle", { fg = fg1 })
hi("NotifyERRORBody", { fg = fg0 })
hi("NotifyWARNBody", { fg = fg0 })
hi("NotifyINFOBody", { fg = fg0 })

-- ── Misc ───────────────────────────────────────────────────────────────────
hi("MatchParen", { fg = blue, bold = true, underline = true })
hi("QuickFixLine", { fg = purple, bg = bg3, bold = true })
hi("Directory", { fg = accent })
hi("Title", { fg = blue, bold = true })
hi("EndOfBuffer", { fg = fg3 })
hi("Winseparator", { fg = fg3 })

-- ── Rainbow pairs (rainbow-delimiters.nvim / nvim-ts-rainbow2) ────────────
-- Level 1 starts at purple, cycling through the accent palette
hi("RainbowDelimiterPurple", { fg = "#d2a8ff" }) -- purple  (functions)
hi("RainbowDelimiterBlue", { fg = "#79c0ff" })   -- blue    (constants)
hi("RainbowDelimiterTeal", { fg = "#72c4c7" })   -- teal    (types)
hi("RainbowDelimiterGreen", { fg = "#7ee787" })  -- green   (tags)
hi("RainbowDelimiterGold", { fg = "yellow" })    -- lblue   (strings)
hi("RainbowDelimiterOrange", { fg = "#ffa657" }) -- orange  (names)
hi("RainbowDelimiterRed", { fg = "#ff7b72" })    -- red     (keywords)

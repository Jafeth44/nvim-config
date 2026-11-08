# Neovim Configuration

A modern, minimal Neovim 0.12+ configuration built from scratch using the native `vim.pack` package manager — no lazy.nvim, no distros, just Lua and the right plugins.

## Features

- **Native package management** via `vim.pack` (Neovim 0.12 built-in)
- **Native LSP** via `nvim-lspconfig` + `mason.nvim` — no third-party LSP plugins
- **Native Treesitter** highlighting via `vim.treesitter` + `ts-install.nvim`
- **Snacks.nvim** as the backbone for explorer, picker, terminal, notifications, and more
- **kami** colorscheme with automatic light/dark switching (`auto-dark-mode.nvim`)
- **Blink.cmp** for fast, fuzzy completion with LSP, path, snippet, and buffer sources — plus bibtex entries when editing LaTeX
- **Conform.nvim** for per-filetype formatting on save
- **Mini.icons** for file icons with Material Icon Theme-inspired colors
- **LaTeX support** via `vimtex` + `texlab`/`ltex` LSPs, continuous compilation, and Skim (macOS) / zathura (Linux) forward/inverse search
- **C# support** via `roslyn.nvim` (the Roslyn language server)
- **Claude Code integration** via `claudecode.nvim` for toggling, sending selections/files, and reviewing diffs from inside Neovim
- **Database UI** via `vim-dadbod` + `vim-dadbod-ui` for browsing connections and running queries

---

## Plugin List

| Plugin | Purpose |
|--------|---------|
| [snacks.nvim](https://github.com/folke/snacks.nvim) | Explorer, picker, terminal, notifier, indent guides, scroll, statuscolumn, words |
| [mini.nvim](https://github.com/echasnovski/mini.nvim) | Icons, pairs, AI textobjects, comments, surround, move, bufremove, splitjoin, trailspace, cursorword, indentscope |
| [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) | LSP client configuration |
| [mason.nvim](https://github.com/williamboman/mason.nvim) | LSP server installer |
| [mason-lspconfig.nvim](https://github.com/williamboman/mason-lspconfig.nvim) | Bridge between mason and lspconfig |
| [blink.cmp](https://github.com/saghen/blink.cmp) | Completion engine |
| [blink-cmp-bibtex](https://github.com/krissen/blink-cmp-bibtex) | Bibtex entry completion for LaTeX buffers |
| [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) | Treesitter queries |
| [ts-install.nvim](https://github.com/lewis6991/ts-install.nvim) | Treesitter parser installer |
| [auto-dark-mode.nvim](https://github.com/f-person/auto-dark-mode.nvim) | Switches `background`/colorscheme with the system theme |
| [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) | Statusline with buffer tabs |
| [which-key.nvim](https://github.com/folke/which-key.nvim) | Keybinding hints |
| [noice.nvim](https://github.com/folke/noice.nvim) | UI replacement for cmdline and notifications |
| [flash.nvim](https://github.com/folke/flash.nvim) | Fast navigation with labels |
| [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim) | Git decorations in the gutter, hunk staging, blame |
| [conform.nvim](https://github.com/stevearc/conform.nvim) | Code formatting |
| [trouble.nvim](https://github.com/folke/trouble.nvim) | Diagnostics / symbols / LSP list |
| [nvim-colorizer.lua](https://github.com/catgoose/nvim-colorizer.lua) | Color code highlighting |
| [nvim-web-devicons](https://github.com/nvim-tree/nvim-web-devicons) | File icons (used by other plugins) |
| [plenary.nvim](https://github.com/nvim-lua/plenary.nvim) | Lua utilities (dependency) |
| [nui.nvim](https://github.com/MunifTanjim/nui.nvim) | UI component library (noice dependency) |
| [friendly-snippets](https://github.com/rafamadriz/friendly-snippets) | Snippet collection for blink.cmp |
| [roslyn.nvim](https://github.com/seblj/roslyn.nvim) | Roslyn LSP client for C# |
| [rustaceanvim](https://github.com/mrcjkb/rustaceanvim) | rust-analyzer client: runnables, testables, debuggables, macro expansion, hover actions |
| [crates.nvim](https://github.com/saecki/crates.nvim) | `Cargo.toml` crate versions, features and completion |
| [nvim-dap](https://github.com/mfussenegger/nvim-dap) + [nvim-dap-ui](https://github.com/rcarriga/nvim-dap-ui) + [nvim-nio](https://github.com/nvim-neotest/nvim-nio) | Debugger (codelldb for Rust) |
| [symbol-usage.nvim](https://github.com/Wansmer/symbol-usage.nvim) | Inline reference-count virtual text above symbols |
| [nvim-ufo](https://github.com/kevinhwang91/nvim-ufo) + [promise-async](https://github.com/kevinhwang91/promise-async) | Treesitter/indent-based folding |
| [smart-paste.nvim](https://github.com/nemanjamalesija/smart-paste.nvim) | Context-aware paste indentation |
| [rainbow-delimiters.nvim](https://github.com/hiphish/rainbow-delimiters.nvim) | Rainbow-colored matching delimiters |
| [vimtex](https://github.com/lervag/vimtex) | LaTeX compilation, viewing, motions, text objects |
| [claudecode.nvim](https://github.com/coder/claudecode.nvim) | Claude Code integration (toggle, send selections/files, diff review) |
| [vim-dadbod](https://github.com/tpope/vim-dadbod) | Database connection/query engine |
| [vim-dadbod-ui](https://github.com/kristijanhusak/vim-dadbod-ui) | UI for browsing connections and running queries |

---

## LSP Support

Managed via Mason with automatic installation where possible. Configured using Neovim 0.12's native `vim.lsp.config` / `vim.lsp.enable` API.

| Language | Server |
|----------|--------|
| Lua | `lua_ls` |
| TypeScript / JavaScript | `vtsls` |
| HTML | `html` |
| CSS | `cssls` |
| C# | `roslyn` (via `roslyn.nvim`) |
| Java | `jdtls` (with Lombok agent) |
| Dart / Flutter | `dartls` (Flutter SDK, not managed by Mason) |
| Swift | `sourcekit` (Xcode, not managed by Mason) |
| Rust | `rust-analyzer` via `rustaceanvim` (from rustup, not Mason; clippy on save) |
| LaTeX | `texlab` (build/diagnostics/format) + `ltex` (grammar, Spanish) |

---

## Key Mappings

`<leader>` is set to `<Space>`.

### Explorer & Terminal

| Key | Action |
|-----|--------|
| `<leader>e` / `<leader>E` | Toggle file explorer (left) |
| `<C-/>` | Toggle terminal (bottom) |

### Picker (Snacks)

| Key | Action |
|-----|--------|
| `<leader><space>` | Smart find files |
| `<leader>,` | Browse open buffers |
| `<leader>/` | Live grep |

### Buffers

| Key | Action |
|-----|--------|
| `<S-h>` / `<S-l>` | Previous / next buffer |
| `<leader>bd` | Delete buffer |

### Git (gitsigns)

| Key | Action |
|-----|--------|
| `]h` / `[h` | Next / prev hunk |
| `<leader>gs` / `<leader>gr` | Stage / reset hunk |
| `<leader>gS` / `<leader>gR` | Stage / reset buffer |
| `<leader>gp` | Preview hunk |
| `<leader>gb` | Blame line |
| `<leader>gd` | Diff this |
| `<leader>gB` | Git browse (open in browser) |
| `ih` (o/x) | Hunk text object |

### LSP

| Key | Action |
|-----|--------|
| `gd` / `gD` | Go to definition / declaration |
| `gr` | References |
| `gi` / `gI` | Go to implementation |
| `gy` | Go to type definition |
| `K` | Hover docs |
| `gK` | Signature help |
| `<leader>ca` | Code action |
| `<leader>cr` | Rename symbol |
| `<leader>cf` | Format file / range (via conform, with LSP fallback) |
| `<leader>cd` | Line diagnostics |
| `[d` / `]d` | Prev / next diagnostic |

### Diagnostics / Trouble

| Key | Action |
|-----|--------|
| `<leader>xx` / `<leader>xX` | Diagnostics (workspace / buffer) |
| `<leader>xs` | Symbols |
| `<leader>xl` | LSP definitions/references list |
| `<leader>xL` / `<leader>xq` | Location list / quickfix list |

### Editing

| Key | Action |
|-----|--------|
| `s` / `S` | Flash jump / Flash treesitter jump |
| `gsa` / `gsd` / `gsr` | Surround add / delete / replace (mini.surround) |
| `<A-j>` / `<A-k>` | Move line down / up (mini.move) |
| `zR` / `zM` | Open / close all folds |
| `zp` | Peek folded lines under cursor |

### Windows

| Key | Action |
|-----|--------|
| `<C-h/j/k/l>` | Navigate windows (normal + terminal) |
| `<leader>ws` / `<leader>wv` | Split below / right |
| `<leader>wd` | Close window |
| `<leader>wo` | Close other windows |
| `<leader>w=` | Equalize windows |
| `<C-↑/↓/←/→>` | Resize window |

### AI / Claude Code

| Key | Action |
|-----|--------|
| `<leader>ac` | Toggle Claude |
| `<leader>af` | Focus Claude |
| `<leader>ar` / `<leader>aC` | Resume / continue Claude session |
| `<leader>am` | Select Claude model |
| `<leader>ab` | Add current buffer |
| `<leader>as` | Send selection to Claude (visual) / add file (explorer buffers) |
| `<leader>aa` / `<leader>ad` | Accept / deny diff |

### Database (dadbod-ui)

| Key | Action |
|-----|--------|
| `<leader>Du` | Toggle DB UI |
| `<leader>Da` | Add DB connection |
| `<leader>Df` | Find DB buffer |
| `<leader>Dr` | Rename DB buffer |
| `<leader>Dl` | Last query info |

### Notifications

| Key | Action |
|-----|--------|
| `<leader>n` | Show notification history |
| `<leader>un` | Dismiss all notifications |

### Other

| Key | Action |
|-----|--------|
| `jk` / `JK` | Escape from insert/visual mode |
| `<leader>qq` | Quit all |
| `[[` / `]]` | Prev / next word reference |

### Rust (`.rs` buffers only)

| Key | Action |
|-----|--------|
| `K` | Hover actions |
| `<leader>ca` | Code action (rust-analyzer grouped) |
| `<leader>cd` / `<leader>ce` | Render diagnostic / explain error |
| `<leader>cR` / `<leader>ct` / `<leader>cD` | Runnables / testables / debuggables |
| `<leader>cm` | Expand macro |
| `<leader>cP` / `<leader>co` | Parent module / open `Cargo.toml` |
| `<leader>cj` | Join lines |

### Debug (nvim-dap)

| Key | Action |
|-----|--------|
| `<leader>db` / `<leader>dB` | Toggle / conditional breakpoint |
| `<leader>dc` | Continue (start) |
| `<leader>di` / `<leader>do` / `<leader>dO` | Step into / over / out |
| `<leader>dr` / `<leader>dl` / `<leader>dt` | REPL / run last / terminate |
| `<leader>du` / `<leader>de` | Toggle UI / eval expression |

### LaTeX (`.tex` buffers only)

| Key | Action |
|-----|--------|
| `<leader>ll` / `<leader>lk` | Compile (continuous) / stop compilation |
| `<leader>lv` | View / forward-search PDF (Skim / zathura) |
| `<leader>le` | Show errors (quickfix) |
| `<leader>lc` / `<leader>lC` | Clean aux files (/ full) |
| `<leader>lt` | Open table of contents |
| `<leader>li` | Project info |
| `ic` / `ac`, `ie` / `ae` | Inner/a command, inner/a environment text objects |
| `[[` / `]]` | Prev / next section (overrides the global word-reference mapping in tex buffers) |

---

## Appearance

- **Theme:** kami, switching between light/dark automatically via `auto-dark-mode.nvim`
- **Statusline:** Lualine with buffer tabs, diagnostics, git branch/diff
- **Icons:** mini.icons with Material Icon Theme-inspired colors
- **Indent guides:** Snacks indent, with mini.indentscope for current-scope highlighting
- **Diagnostics:** Virtual text inline with Nerd Font signs

---

## Directory Structure

```
~/.config/nvim/
├── init.lua                  # Leader keys, VimTeX globals, entry point
├── lua/
│   ├── config/
│   │   ├── options.lua       # vim.opt settings
│   │   ├── autocmds.lua      # Filetype indent rules, yank highlight, Treesitter autostart
│   │   ├── keymaps.lua       # General keybindings + LspAttach keymaps
│   │   └── diagnostics.lua   # vim.diagnostic config
│   └── plugins/
│       ├── init.lua          # Plugin load order
│       ├── mini.lua
│       ├── icons.lua
│       ├── snacks.lua
│       ├── treesitter.lua
│       ├── lualine.lua
│       ├── whichkey.lua
│       ├── noice.lua
│       ├── flash.lua
│       ├── gitsigns.lua
│       ├── blink.lua
│       ├── mason.lua         # LSP server configs
│       ├── conform.lua
│       ├── trouble.lua
│       ├── colorizer.lua
│       ├── snippets.lua
│       ├── plenary.lua
│       ├── roslyn.lua
│       ├── symbol-usage.lua
│       ├── ufo.lua
│       ├── smart-paste.lua
│       ├── rainbow.lua
│       ├── autodark.lua
│       ├── tex.lua           # vimtex
│       ├── bibtex.lua        # blink-cmp-bibtex
│       ├── claude.lua        # claudecode.nvim
│       └── dadbod.lua        # vim-dadbod + vim-dadbod-ui
├── ftplugin/
│   └── tex.lua                # LaTeX-only settings and keymaps
├── colors/
│   └── kami.lua
└── nvim-pack-lock.json        # Plugin lockfile (committed)
```

Treesitter parsers are installed by `ts-install.nvim` outside the repo (under `~/.local/share/nvim/ts-install`), not checked into this config.

---

## Installation

### Requirements

- Neovim 0.12+
- Git
- A [Nerd Font](https://www.nerdfonts.com/)
- `tree-sitter` CLI: `npm install -g tree-sitter-cli`
- `ripgrep`: `brew install ripgrep`
- `fd`: `brew install fd`

Optional, for LaTeX support:

- A LaTeX distribution providing `latexmk` (e.g. MacTeX)
- [Skim](https://skim-app.sourceforge.io/) for PDF viewing and forward/inverse search on macOS
- [zathura](https://pwmt.org/projects/zathura/) (`zathura-pdf-mupdf`) for the same on Linux

Optional, for Rust support:

- `rustup` with the `rust-analyzer`, `rust-src`, `clippy` and `rustfmt` components (on Arch, also symlink `rust-analyzer` → `rustup`, since the package ships no proxy for it)
- `codelldb` (`:MasonInstall codelldb`) for debugging

Optional, for C# support:

- .NET SDK (for the Roslyn language server)

### Setup

```bash
git clone https://github.com/Jafeth44/nvim-config ~/.config/nvim
nvim
```

On first launch, `vim.pack` will install all plugins automatically. Then install LSP servers via:

```vim
:Mason
```

---

## Notes

- Plugin versions are locked via `nvim-pack-lock.json` for reproducibility
- Snacks explorer is used instead of neo-tree/nvim-tree, with mini.icons for file icons
- Swift and Dart LSPs are not managed by Mason — they come with Xcode and the Flutter SDK respectively
- `blink-cmp-bibtex` reads references from `~/Documents/_refs/references.bib`; update the path in `lua/plugins/blink.lua` if yours lives elsewhere

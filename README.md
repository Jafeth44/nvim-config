# 🌙 Neovim Configuration

A modern, minimal Neovim 0.12+ configuration built from scratch using the native `vim.pack` package manager — no lazy.nvim, no distros, just Lua and the right plugins.

## ✨ Features

- **Native package management** via `vim.pack` (Neovim 0.12 built-in)
- **Native LSP** via `nvim-lspconfig` + `mason.nvim` — no third-party LSP plugins
- **Native Treesitter** highlighting via `vim.treesitter` + `ts-install.nvim`
- **Snacks.nvim** as the backbone for explorer, picker, terminal, notifications, and more
- **Tokyo Night** colorscheme
- **Blink.cmp** for fast, fuzzy completion with LSP, snippets, and buffer sources
- **Conform.nvim** for auto-formatting on save
- **Mini.icons** for file icons with Material Icon Theme-inspired colors

---

## 📦 Plugin List

| Plugin | Purpose |
|--------|---------|
| [snacks.nvim](https://github.com/folke/snacks.nvim) | Explorer, picker, terminal, notifier, indent guides, scroll, statuscolumn, words |
| [mini.nvim](https://github.com/nvim-mini/mini.nvim) | Icons, pairs, AI textobjects, comments, surround, move, bufremove, splitjoin, trailspace, cursorword |
| [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) | LSP client configuration |
| [mason.nvim](https://github.com/williamboman/mason.nvim) | LSP server installer |
| [mason-lspconfig.nvim](https://github.com/williamboman/mason-lspconfig.nvim) | Bridge between mason and lspconfig |
| [blink.cmp](https://github.com/saghen/blink.cmp) | Completion engine |
| [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) | Treesitter queries |
| [ts-install.nvim](https://github.com/lewis6991/ts-install.nvim) | Treesitter parser installer |
| [tokyonight.nvim](https://github.com/folke/tokyonight.nvim) | Colorscheme |
| [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) | Statusline with buffer tabs |
| [which-key.nvim](https://github.com/folke/which-key.nvim) | Keybinding hints |
| [noice.nvim](https://github.com/folke/noice.nvim) | UI replacement for cmdline and notifications |
| [flash.nvim](https://github.com/folke/flash.nvim) | Fast navigation with labels |
| [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim) | Git decorations in the gutter |
| [conform.nvim](https://github.com/stevearc/conform.nvim) | Code formatting |
| [trouble.nvim](https://github.com/folke/trouble.nvim) | Diagnostics list |
| [nvim-colorizer.lua](https://github.com/NvChad/nvim-colorizer.lua) | Color code highlighting |
| [nvim-web-devicons](https://github.com/nvim-tree/nvim-web-devicons) | File icons (used by other plugins) |
| [plenary.nvim](https://github.com/nvim-lua/plenary.nvim) | Lua utilities |

---

## 🔧 LSP Support

Managed via Mason with automatic installation. Configured using Neovim 0.12's native `vim.lsp.config` / `vim.lsp.enable` API.

| Language | Server |
|----------|--------|
| Lua | `lua_ls` |
| TypeScript / JavaScript | `vtsls` |
| HTML | `html` |
| CSS | `cssls` |
| C# | `omnisharp` |
| Java | `jdtls` |
| Dart / Flutter | `dartls` (Flutter SDK) |
| Swift | `sourcekit` (Xcode) |

---

## ⌨️ Key Mappings

`<leader>` is set to `<Space>`.

### Explorer & Terminal

| Key | Action |
|-----|--------|
| `<leader>e` | Toggle file explorer (left) |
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
| `<S-h>` | Previous buffer |
| `<S-l>` | Next buffer |
| `<leader>bd` | Delete buffer |

### Git

| Key | Action |
|-----|--------|
| `<leader>gg` | Open Lazygit |
| `<leader>gB` | Git browse (open in browser) |

### LSP

| Key | Action |
|-----|--------|
| `gd` | Go to definition |
| `gD` | Go to declaration |
| `gr` | References |
| `gi` | Go to implementation |
| `gy` | Go to type definition |
| `K` | Hover docs |
| `gK` | Signature help |
| `<leader>ca` | Code action |
| `<leader>cr` | Rename symbol |
| `<leader>cf` | Format file / range |
| `<leader>cd` | Line diagnostics |
| `[d` / `]d` | Prev / next diagnostic |

### Windows

| Key | Action |
|-----|--------|
| `<C-h/j/k/l>` | Navigate windows (normal + terminal) |
| `<leader>ws` | Split below |
| `<leader>wv` | Split right |
| `<leader>wd` | Close window |
| `<leader>wo` | Close other windows |
| `<leader>w=` | Equalize windows |
| `<C-↑/↓/←/→>` | Resize window |

### Notifications

| Key | Action |
|-----|--------|
| `<leader>n` | Show notification history |
| `<leader>un` | Dismiss all notifications |

### Other

| Key | Action |
|-----|--------|
| `jk` | Escape from insert mode |
| `<leader>qq` | Quit all |
| `[[` / `]]` | Prev / next word reference |

---

## 🎨 Appearance

- **Theme:** Tokyo Night
- **Statusline:** Lualine with buffer tabs, diagnostics, git branch/diff, and clock
- **Icons:** mini.icons with Material Icon Theme-inspired directory colors
- **Indent guides:** Snacks indent
- **Diagnostics:** Virtual text inline with Nerd Font signs

---

## 📁 Directory Structure

```
~/.config/nvim/
├── init.lua              # Options, globals, entry point
├── lua/
│   ├── config/
│   │   ├── keymaps.lua   # All keybindings
│   │   ├── options.lua   # Extra options
│   │   └── diagnostics.lua # Diagnostic config
│   └── plugins/
│       ├── init.lua      # Plugin load order
│       ├── snacks.lua    # Snacks + LSP config
│       ├── icons.lua     # mini.icons setup
│       ├── treesitter.lua
│       ├── tokyonight.lua
│       ├── lualine.lua
│       ├── blink.lua
│       ├── conform.lua
│       ├── noice.lua
│       ├── flash.lua
│       ├── gitsigns.lua
│       ├── mason.lua
│       ├── trouble.lua
│       ├── whichkey.lua
│       ├── mini.lua
│       ├── colorizer.lua
│       ├── snippets.lua
│       └── plenary.lua
├── parser/               # Compiled treesitter parsers
├── queries/              # Treesitter queries (from nvim-treesitter)
└── nvim-pack-lock.json   # Plugin lockfile (committed)
```

---

## 🚀 Installation

### Requirements

- Neovim 0.12+
- Git
- A [Nerd Font](https://www.nerdfonts.com/)
- `tree-sitter` CLI: `npm install -g tree-sitter-cli`
- `ripgrep`: `brew install ripgrep`
- `fd`: `brew install fd`
- `lazygit`: `brew install lazygit`

### Setup

```bash
git clone https://github.com/yourusername/nvim-config ~/.config/nvim
nvim
```

On first launch, `vim.pack` will install all plugins automatically. Then install LSP servers via:

```vim
:Mason
```

---

## 📝 Notes

- Plugin versions are locked via `nvim-pack-lock.json` for reproducibility
- Treesitter parsers are pre-compiled and stored in `~/.config/nvim/parser/`
- Snacks explorer is used instead of neo-tree/nvim-tree, with mini.icons for file icons
- Swift and Dart LSPs are not managed by Mason — they come with Xcode and the Flutter SDK respectively

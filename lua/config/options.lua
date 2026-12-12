vim.opt.termguicolors = true
vim.opt.number = true                             -- line number
vim.opt.relativenumber = true                     -- relative line numbers
vim.opt.cursorline = true                         -- highlight current line
vim.opt.wrap = false                              -- do not wrap lines by default
vim.opt.scrolloff = 10                            -- keep 10 lines above/below cursor
vim.opt.sidescrolloff = 10                        -- keep 10 lines to left/right of cursor

vim.opt.tabstop = 2                               -- tabwidth
vim.opt.shiftwidth = 2                            -- indent width
vim.opt.softtabstop = 2                           -- soft tab stop not tabs on tab/backspace
vim.opt.expandtab = true                          -- use spaces instead of tabs
vim.opt.smartindent = true                        -- smart auto-indent
vim.opt.autoindent = true                         -- copy indent from current line

vim.opt.ignorecase = true                         -- case insensitive search
vim.opt.smartcase = true                          -- case sensitive if uppercase in string
vim.opt.hlsearch = true                           -- highlight search matches
vim.opt.incsearch = true                          -- show matches as you type

vim.opt.signcolumn = "yes"                        -- always show a sign column
vim.opt.showmatch = true                          -- highlights matching brackets
vim.opt.cmdheight = 1                             -- single line command line
vim.opt.completeopt = "menuone,noinsert,noselect" -- completion options
vim.opt.showmode = false                          -- do not show the mode, instead have it in statusline
vim.opt.pumheight = 10                            -- popup menu height
vim.opt.pumblend = 10                             -- popup menu transparency
vim.opt.winblend = 0                              -- floating window transparency
vim.opt.conceallevel = 0                          -- do not hide markup
vim.opt.concealcursor = ""                        -- do not hide cursorline in markup
vim.opt.synmaxcol = 300                           -- syntax highlighting limit
vim.opt.fillchars = { eob = " " }                 -- hide "~" on empty lines

local undodir = vim.fn.expand("~/.vim/undodir")
if
    vim.fn.isdirectory(undodir) == 0 -- create undodir if nonexistent
then
  vim.fn.mkdir(undodir, "p")
end

vim.opt.backup = false                  -- do not create a backup file
vim.opt.writebackup = false             -- do not write to a backup file
vim.opt.swapfile = false                -- do not create a swapfile
vim.opt.undofile = true                 -- do create an undo file
vim.opt.undodir = undodir               -- set the undo directory
vim.opt.updatetime = 300                -- faster completion
vim.opt.timeoutlen = 500                -- timeout duration
vim.opt.ttimeoutlen = 0                 -- key code timeout
vim.opt.autoread = true                 -- auto-reload changes if outside of neovim
vim.opt.autowrite = false               -- do not auto-save

vim.opt.hidden = true                   -- allow hidden buffers
vim.opt.errorbells = false              -- no error sounds
vim.opt.backspace = "indent,eol,start"  -- better backspace behaviour
vim.opt.autochdir = false               -- do not autochange directories
vim.opt.iskeyword:append("-")           -- include - in words
vim.opt.path:append("**")               -- include subdirs in search
vim.opt.selection = "inclusive"         -- include last char in selection
vim.opt.mouse = "a"                     -- enable mouse support
vim.opt.clipboard:append("unnamedplus") -- use system clipboard

-- Dentro de Rex (local o remoto) se usa OSC 52: Rex lleva la copia hasta el
-- portapapeles de la máquina del cliente Rex (p. ej. el Mac), sea cual sea el
-- servidor. wl-copy aquí escribiría en el portapapeles de GNOME de esta máquina.
local in_rex = vim.env.REX_BLOCK ~= nil or vim.env.TERM_PROGRAM == "rex"

-- En GNOME/Wayland, wl-paste a veces se queda colgado y congela nvim.
-- Se envuelve en `timeout` para que nunca bloquee más de 1 segundo.
if not in_rex and vim.env.WAYLAND_DISPLAY and vim.fn.executable("wl-paste") == 1 then
  vim.g.clipboard = {
    name = "wl-clipboard-timeout",
    copy = {
      ["+"] = { "wl-copy", "--type", "text/plain" },
      ["*"] = { "wl-copy", "--primary", "--type", "text/plain" },
    },
    paste = {
      ["+"] = { "timeout", "1", "wl-paste", "--no-newline" },
      ["*"] = { "timeout", "1", "wl-paste", "--no-newline", "--primary" },
    },
    cache_enabled = 1,
  }
elseif in_rex or not vim.env.DISPLAY then
  -- En Rex o sin display gráfico (p. ej. por SSH): OSC 52 para copiar al
  -- portapapeles del terminal cliente. Ni Rex ni la mayoría de terminales
  -- responden a lecturas OSC 52, así que "+p usa el registro sin nombre;
  -- para pegar del sistema usa Cmd+V / Ctrl+Shift+V (bracketed paste).
  local osc52 = require("vim.ui.clipboard.osc52")
  local function paste()
    return { vim.fn.split(vim.fn.getreg(""), "\n"), vim.fn.getregtype("") }
  end
  vim.g.clipboard = {
    name = "osc52",
    copy = { ["+"] = osc52.copy("+"), ["*"] = osc52.copy("*") },
    paste = { ["+"] = paste, ["*"] = paste },
  }
end
vim.opt.modifiable = true               -- allow buffer modifications

vim.opt.splitbelow = true               -- horizontal splits go below
vim.opt.splitright = true               -- vertical splits go right

vim.opt.wildmenu = true                 -- tab completion
vim.opt.wildmode =
"longest:full,full"                     -- complete longest common match, full completion list, cycle through with Tab
vim.opt.diffopt:append("linematch:60")  -- improve diff display
vim.opt.redrawtime = 10000              -- increase neovim redraw tolerance
vim.opt.maxmempattern = 20000           -- increase max memory
vim.opt.laststatus = 3

vim.pack.add({ "https://github.com/folke/snacks.nvim" })

-- iTerm2 (macOS) soporta el protocolo de graficos de kitty (verificado a mano:
-- transmision + posicionamiento absoluto funcionan), pero NO soporta los
-- "unicode placeholders" que snacks usa para el modo inline (imagen fluyendo
-- dentro del texto), asi que la imagen se transmite pero nunca se ve.
-- Forzamos la deteccion como "wezterm" (soportado=true, placeholders=false)
-- para que use el mismo fallback de ventana flotante que wezterm.
-- Ghostty (Linux) se detecta solo y si soporta placeholders/inline.
if vim.env.TERM_PROGRAM == "iTerm.app" then
  vim.env.SNACKS_WEZTERM = "true"
end

require("snacks").setup({
  bigfile = { enabled = true },
  dashboard = { enabled = false },
  explorer = {
    enabled = true,
    trash = true,
  },
  image = { enabled = true },
  indent = { enabled = true, scope = { enabled = false } },
  input = { enabled = true },
  notifier = { enabled = true },
  quickfile = { enabled = true },
  scroll = { enabled = true },
  statuscolumn = { enabled = true },
  words = { enabled = true },
  picker = {
    enabled = true,
    sources = {
      explorer = {
        layout = {
          autohide = { "input" },
          layout = {
            width = 38,
          }
        }
      }
    }
  },
  terminal = { enabled = true },
})

-- Bug de snacks.nvim (no es especifico de una terminal): Image.new() cachea
-- las imagenes ya enviadas por ruta de archivo y nunca resetea `sent` cuando
-- Image:del() le pide a la terminal que borre los datos al cerrarse el
-- ultimo placement. Al reabrir el mismo archivo, snacks asume que la
-- terminal todavia tiene la data y solo reenvia un "put" que referencia un
-- id ya borrado -> no aparece nada, sin error visible (las respuestas vienen
-- silenciadas por defecto). Se arregla forzando un reenvio limpio: se limpia
-- el cache de imagenes cada vez que se cierra un buffer.
vim.api.nvim_create_autocmd({ "BufWipeout", "BufDelete" }, {
  callback = function()
    vim.schedule(function()
      Snacks.image.image.clear()
    end)
  end,
})

-- svg no esta en la lista de formatos soportados por snacks. No lo agregamos
-- ahi porque el coder SVG nativo de ImageMagick (el que snacks usaria) es
-- muy limitado: rompe con gradientes/filtros (probado con un svg simple,
-- renderiza todo negro) en vez de usar el delegado "rsvg-convert" que
-- ImageMagick tiene configurado pero no prioriza. Rasterizamos el svg
-- nosotros con rsvg-convert (via `brew install librsvg`) a un png cacheado
-- y se lo pasamos ya convertido a snacks.
if vim.fn.executable("rsvg-convert") == 1 then
  local svg_cache = vim.fn.stdpath("cache") .. "/snacks-svg"

  local function svg_png(src)
    vim.fn.mkdir(svg_cache, "p")
    local png = svg_cache .. "/" .. vim.fn.sha256(src) .. ".png"
    if vim.fn.filereadable(png) == 0 or vim.fn.getftime(png) < vim.fn.getftime(src) then
      vim.fn.system({ "rsvg-convert", "-o", png, src })
    end
    return png
  end

  -- el protocolo kitty dibuja la imagen en una capa de graficos que queda
  -- DETRAS del texto normal de la terminal, asi que hay que limpiar las
  -- lineas del buffer al volver a modo imagen o el xml tapa la imagen.
  local function svg_show_image(buf, src)
    Snacks.image.placement.clean(buf)
    vim.bo[buf].modifiable = true
    vim.api.nvim_buf_set_lines(buf, 0, -1, false, {})
    Snacks.image.buf.attach(buf, { src = svg_png(src) })
    vim.b[buf].svg_view = "image"
  end

  local function svg_show_code(buf, src)
    Snacks.image.placement.clean(buf)
    Snacks.util.bo(buf, { filetype = "xml", modifiable = true, modified = false, swapfile = false })
    vim.api.nvim_buf_set_lines(buf, 0, -1, false, vim.fn.readfile(src))
    vim.bo[buf].modified = false
    vim.b[buf].svg_view = "code"
  end

  vim.api.nvim_create_autocmd("BufReadCmd", {
    pattern = "*.svg",
    callback = function(e)
      local src = vim.api.nvim_buf_get_name(e.buf)
      svg_show_image(e.buf, src)
      vim.keymap.set("n", "<leader>ui", function()
        if vim.b[e.buf].svg_view == "image" then
          svg_show_code(e.buf, src)
        else
          svg_show_image(e.buf, src)
        end
      end, { buffer = e.buf, desc = "Toggle svg code/image" })
    end,
  })
end

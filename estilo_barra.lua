local beautiful = require("beautiful")
local awful = require("awful")

-- Paleta unificada CARLOSDGD OS
beautiful.bg_normal     = "#0d0d0dCC"
beautiful.bg_focus      = "#2b140aEE"
beautiful.bg_urgent     = "#ff2a00"
beautiful.bg_minimize   = "#141414AA"
beautiful.bg_systray    = "#0d0d0d"

beautiful.fg_normal     = "#cccccc"
beautiful.fg_focus      = "#ff6600"
beautiful.fg_urgent     = "#ffffff"
beautiful.fg_minimize   = "#666666"

-- Bordes de ventanas
beautiful.border_width  = 2
beautiful.border_normal = "#1f1f1f"
beautiful.border_focus  = "#ff5500"
beautiful.border_marked = "#ffaa00"

-- Estilo de las etiquetas de escritorios (1..9)
beautiful.taglist_bg_focus    = "#ff550033"
beautiful.taglist_fg_focus    = "#ff6600"
beautiful.taglist_bg_occupied = "#1a1a1a88"
beautiful.taglist_fg_occupied = "#ffffff"
beautiful.taglist_bg_empty    = "transparent"
beautiful.taglist_fg_empty    = "#555555"

-- Aplicar fondo translúcido y borde sutil naranja a la barra superior
awful.screen.connect_for_each_screen(function(s)
    if s.mywibox then
        s.mywibox.bg = "#0d0d0dCC"
        s.mywibox.fg = "#e0e0e0"
        s.mywibox.border_width = 1
        s.mywibox.border_color = "#ff550055"
    end
end)

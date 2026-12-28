local awful = require("awful")
local wibox = require("wibox")
local gears = require("gears")

local function crear_boton(icono, comando, tooltip_texto)
    local img = wibox.widget {
        image = icono,
        resize = true,
        forced_width = 30,
        forced_height = 30,
        widget = wibox.widget.imagebox
    }

    local contenedor = wibox.widget {
        {
            img,
            margins = 8,
            widget = wibox.container.margin
        },
        bg = "#141414",
        shape = function(cr, w, h) gears.shape.rounded_rect(cr, w, h, 8) end,
        border_width = 1,
        border_color = "#2a2a2a",
        widget = wibox.container.background
    }

    awful.tooltip({
        objects = { contenedor },
        text = tooltip_texto,
        bg = "#0f0f0f",
        fg = "#ff5500",
        border_color = "#ff5500",
        border_width = 1
    })

    contenedor:connect_signal("mouse::enter", function()
        contenedor.bg = "#2b140a"
        contenedor.border_color = "#ff5500"
    end)

    contenedor:connect_signal("mouse::leave", function()
        contenedor.bg = "#141414"
        contenedor.border_color = "#2a2a2a"
    end)

    contenedor:buttons(gears.table.join(
        awful.button({}, 1, function()
            awful.spawn.with_shell(comando)
        end)
    ))

    return contenedor
end

awful.screen.connect_for_each_screen(function(s)
    local dock = wibox({
        screen = s,
        width = 58,
        height = 350,
        x = 12,
        y = (s.geometry.height / 2) - 180,
        bg = "#0d0d0dCC",
        border_width = 2,
        border_color = "#ff5500",
        shape = function(cr, w, h) gears.shape.rounded_rect(cr, w, h, 12) end,
        ontop = true,
        visible = true,
        type = "dock"
    })

    dock:setup {
        {
            layout = wibox.layout.fixed.vertical,
            spacing = 10,
            crear_boton("/usr/share/icons/Papirus/48x48/apps/utilities-terminal.svg", "alacritty", "Terminal"),
            crear_boton("/usr/share/icons/Papirus/48x48/apps/visual-studio-code.svg", "/home/carlosdgd/Aplicaciones/vscode/code", "VS Code"),
            crear_boton("/usr/share/icons/Papirus/48x48/apps/goterminal.svg", "alacritty -e opencode", "OpenCode AI"),
            crear_boton("/usr/share/icons/Papirus/48x48/apps/system-file-manager.svg", "thunar", "Archivos"),
            crear_boton("/usr/share/icons/Papirus/48x48/apps/applications-games.svg", "steam steam://rungameid/367520", "Hollow Knight"),
            crear_boton("/usr/share/icons/Papirus/48x48/apps/com.spotify.Client.svg", "flatpak run com.spotify.Client", "Spotify"),
        },
        margins = 6,
        widget = wibox.container.margin
    }

    -- Función para ocultar el dock si hay alguna ventana maximizada o en pantalla completa
    local function actualizar_visibilidad()
        local ocultar = false
        for _, c in ipairs(s.clients) do
            if not c.minimized and (c.maximized or c.fullscreen) then
                ocultar = true
                break
            end
        end
        dock.visible = not ocultar
    end

    -- Escuchar cambios en las ventanas y escritorios
    client.connect_signal("property::maximized", actualizar_visibilidad)
    client.connect_signal("property::fullscreen", actualizar_visibilidad)
    client.connect_signal("property::minimized", actualizar_visibilidad)
    client.connect_signal("unmanage", actualizar_visibilidad)
    client.connect_signal("manage", actualizar_visibilidad)
    tag.connect_signal("property::selected", actualizar_visibilidad)
end)

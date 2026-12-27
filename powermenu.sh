#!/bin/bash

opciones="⏻  Apagar\n  Reiniciar\n  Suspender\n  Cerrar sesión"

elegido=$(echo -e "$opciones" | rofi -dmenu -i -p "Sistema:" -theme-str '
window { width: 300px; }
listview { lines: 4; }
inputbar { enabled: false; }
')

case "$elegido" in
    *"Apagar"*) systemctl poweroff ;;
    *"Reiniciar"*) systemctl reboot ;;
    *"Suspender"*) systemctl suspend ;;
    *"Cerrar sesión"*) awesome-client 'awesome.quit()' ;;
esac

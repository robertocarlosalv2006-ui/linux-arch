#!/bin/bash
# Instala Spotify con Flatpak y crea accesos directos en el escritorio y el menú de aplicaciones.
set -e

DIR="$(cd "$(dirname "$0")" && pwd)"

echo "==> Instalando Spotify (Flatpak)..."
flatpak install --user -y flathub com.spotify.Client

echo "==> Creando acceso directo en el escritorio..."
mkdir -p "$HOME/Desktop"
cp "$DIR/spotify.desktop" "$HOME/Desktop/Spotify.desktop"
chmod +x "$HOME/Desktop/Spotify.desktop"
gio set "$HOME/Desktop/Spotify.desktop" metadata::trusted true 2>/dev/null || true

echo "==> Listo. Ya puedes abrir Spotify desde el escritorio, el dock o el menú de aplicaciones (rofi)."

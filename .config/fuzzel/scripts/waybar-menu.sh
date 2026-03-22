#!/bin/bash

THEMES_DIR="$HOME/.config/waybar/themes"
WAYBAR_CONF_DIR="$HOME/.config/waybar"

# 1. Listar carpetas en el directorio de temas
theme_list=$(ls "$THEMES_DIR")

# 2. Seleccionar tema con Fuzzel
selected_theme=$(echo "$theme_list" | fuzzel --dmenu -p "Seleccionar Tema: " -i)

# 3. Validar selección
if [ -z "$selected_theme" ]; then
    exit 0
fi

# 4. Cambiar enlaces simbólicos (Symlinks)
# Esto apunta el config y style.css principal a los del tema elegido
ln -sf "$THEMES_DIR/$selected_theme/config.jsonc" "$WAYBAR_CONF_DIR/config.jsonc"
ln -sf "$THEMES_DIR/$selected_theme/style.css" "$WAYBAR_CONF_DIR/style.css"

# 5. Reiniciar Waybar para aplicar cambios
killall waybar
waybar & disown

notify-send "Waybar" "Tema '$selected_theme' aplicado con éxito"

#!/bin/bash

MODE=${1:-"light"}

# Directorio donde se guardará la imagen
DIR="$HOME/Imágenes/Bing"
mkdir -p "$DIR"

# Obtener la URL de la imagen de hoy (JSON de Bing)
PICTURE_URL=$(curl -s "https://www.bing.com/HPImageArchive.aspx?format=js&idx=0&n=1&mkt=en-US" | jq -r '.images[0].url')
FULL_URL="https://www.bing.com$PICTURE_URL"
IMG_NAME=$(echo $PICTURE_URL | cut -d'.' -f2).jpg
FILE_PATH="$DIR/$IMG_NAME"

# Descargar si no existe ya
if [ ! -f "$FILE_PATH" ]; then
    curl -s "$FULL_URL" -o "$FILE_PATH"
fi

# Matar instancias previas de swaybg y lanzar la nueva
pkill swaybg
swaybg -i "$FILE_PATH" -m fill &

# Generar colore con matugen y aplicar
# matugen image "$FILE_PATH" -m dark -t waybar -t swaync
# matugen image "$FILE_PATH" -m light
matugen image "$FILE_PATH" -m "$MODE"

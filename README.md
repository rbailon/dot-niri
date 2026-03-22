# dot-niri
# LEEME 
Dotfiles personalizados para *NIRI (compositor de ventanas tipo mosaico para wayland)* 

## Description 
El objetivo es conservar y registrar los cambios de los archivos de configuración y personalizaciones usados con la interfaz gráfica *NIRI*.

## Requisitos base para su uso
  - niri: Compositor de ventanas tipo mosaico para Wayland (tiling window manager)
  - fuzzel: Lanzador de aplicaciones para Wayland
  - foot: Emulador de terminal rápido, ligero y minimalista para Wayland
  - swaylock-effects: Fork mejorada de swaylock, el bloqueador de pantalla para Wayland
  - swaync: Demonio/centro de notificaciones personalizable para entornos Wayland (especialmente Sway)
  - waybar: Barra de estado/panel altamente personalizable para compositores Wayland 
  - wlogout: Menú/pantalla de salida gráfica (logout, reiniciar, apagar) para entornos Wayland
  - waypaper: Configurador de fondos de pantalla GUI para gestores de ventanas Wayland y Xorg
  - matugen: Herramienta que genera esquemas de colores automáticos basados en el estilo "Material You" (Material Design 3) a partir de una imagen de fondo o un color


### Extras
  - TigerVNC: Implementación (servidor y cliente) de VNC para control remoto de escritorios


### Archlinux
  ```sh
  sudo pacman -Syu niri fuzzel foot swaync waybar waypaper matugen
  paru -S swaylock-effects wlogout
  ```
> Login Manager: la idea es usar greetd

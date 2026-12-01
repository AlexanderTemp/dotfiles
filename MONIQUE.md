# Monique: monitores y workspaces

Se configura a mano en cada máquina (`Super+Shift+o`). Sin esto no hay monitor principal y Waybar sale en todas las pantallas.

## Configurar

1. Ajusta posición/resolución y **Apply**.
2. Icono **⊞** (Workspace rules) → **Quick Setup**.
3. 10 workspaces al monitor principal, 0 al secundario.
4. **Generate** → **Apply**.

El principal es el que tiene el **workspace 1**: ahí van Waybar y los workspaces numerados; los del secundario toman el nombre de la pantalla.

**Default Monitor** no sirve en sway (solo Niri/Hyprland).

## Comprobar

```
cat ~/.config/waybar/monitors.jsonc
```

Debe mostrar `{ "output": "<principal>" }`. Si sale `{}`, falta la regla del workspace 1.

## Workspace con nombre de pantalla en el principal

Pasa al cambiar de principal con la sesión abierta. Arreglo: `Super+1` o

```
swaymsg 'rename workspace "DP-1" to "1"'
```

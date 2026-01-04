# XFCE like Sway

## Voraussetzungen

The scripts require an X11 server.

The script requires the following tools for execution:

* xdotool – for window and mouse management
* wmctrl – for window management via the window manager
* xrandr – for monitor information

## XFCE Sway-Style Keybindings

| Function          | Shortcut                    | Script                     |
|-------------------|-----------------------------|----------------------------|
| Tile left/right ½ | Super + H / L               | `tile.sh h/l`              |
| Tile top/bottom ½ | Super + J / K               | `tile.sh j/k`              |
| Tile left/right ⅓ | Ctrl + Super + H / L        | `tile.sh h3/l3`            |
| Tile left/right ⅔ | Alt + Super + H / L         | `tile.sh h2/l2`            |
| Resize cycle      | Shift + Super + H / L       | `tile-cycle.sh left/right` |
| Monitor focus     | Shift + Alt + Super + H / L | `focus-monitor.sh`         |
| Center window     | Super + C                   | `tile.sh c`                |
| Fullscreen toggle | Super + F                   | `tile.sh f`                |

## Workspace setup

- Workspaces 1–4 → left monitor
- Workspaces 5–8 → right monitor
- Mouse decides with focus-monitor.sh on which monitor the workspace becomes active

## Explanation

- HJKL tiling incl. ⅓ / ⅔ layouts
- Resize cycles
- Monitor focus (pseudo output)
- Mouse follows a window automatically
- Center / Fullscreen
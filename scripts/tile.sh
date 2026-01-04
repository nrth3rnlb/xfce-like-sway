#!/bin/bash
# XFCE-Sway-style tiling with mouse-follow

eval "$(xdotool getmouselocation --shell)"
win=$(xdotool getactivewindow)

# Find monitor under mouse
while read -r line; do
  [[ $line != *" connected "* ]] && continue
  [[ $line =~ ([0-9]+)x([0-9]+)\+([0-9]+)\+([0-9]+) ]] || continue
  MW=${BASH_REMATCH[1]}
  MH=${BASH_REMATCH[2]}
  MX=${BASH_REMATCH[3]}
  MY=${BASH_REMATCH[4]}
  if (( X >= MX && X < MX + MW && Y >= MY && Y < MY + MH )); then
    break
  fi
done < <(xrandr --query)

# Remove maximization
wmctrl -ir "$win" -b remove,maximized_vert,maximized_horz

# Move / resize window
case "$1" in
  h|left) wmctrl -ir "$win" -e "0,$MX,$MY,$((MW/2)),$MH" ;;
  l|right) wmctrl -ir "$win" -e "0,$((MX+MW/2)),$MY,$((MW/2)),$MH" ;;
  j|down) wmctrl -ir "$win" -e "0,$MX,$((MY+MH/2)),$MW,$((MH/2))" ;;
  k|up) wmctrl -ir "$win" -e "0,$MX,$MY,$MW,$((MH/2))" ;;
  h3) wmctrl -ir "$win" -e "0,$MX,$MY,$((MW/3)),$MH" ;;
  l3) wmctrl -ir "$win" -e "0,$((MX+MW*2/3)),$MY,$((MW/3)),$MH" ;;
  h2) wmctrl -ir "$win" -e "0,$MX,$MY,$((MW*2/3)),$MH" ;;
  l2) wmctrl -ir "$win" -e "0,$((MX+MW/3)),$MY,$((MW*2/3)),$MH" ;;
  c|center) wmctrl -ir "$win" -e "0,$((MX+MW/4)),$((MY+MH/4)),$((MW/2)),$((MH/2))" ;;
  f|fullscreen) wmctrl -ir "$win" -b toggle,fullscreen ;;
  *) echo "Usage: tile.sh {h|j|k|l|h3|l3|h2|l2|c|f}" ;;
esac

# Get new window geometry
eval "$(xdotool getwindowgeometry --shell "$win")"

# Place mouse in the center of the window
xdotool mousemove $((X + WIDTH/2)) $((Y + HEIGHT/2))
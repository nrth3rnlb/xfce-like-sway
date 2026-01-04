#!/bin/bash
# XFCE-Sway-style resize cycle ½ → ⅔ → Full → ½ + Mouse-Follow

eval "$(xdotool getmouselocation --shell)"
win=$(xdotool getactivewindow)

# Monitor under mouse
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

# Window geometry
eval "$(xdotool getwindowgeometry --shell "$win")"

wmctrl -ir "$win" -b remove,maximized_vert,maximized_horz

case "$1" in
  left)
    if (( WIDTH < MW*2/3 )); then
      wmctrl -ir "$win" -e "0,$MX,$MY,$((MW*2/3)),$MH"
    elif (( WIDTH < MW )); then
      wmctrl -ir "$win" -e "0,$MX,$MY,$MW,$MH"
    else
      wmctrl -ir "$win" -e "0,$MX,$MY,$((MW/2)),$MH"
    fi
    ;;
  right)
    if (( WIDTH < MW*2/3 )); then
      wmctrl -ir "$win" -e "0,$((MX+MW/3)),$MY,$((MW*2/3)),$MH"
    elif (( WIDTH < MW )); then
      wmctrl -ir "$win" -e "0,$MX,$MY,$MW,$MH"
    else
      wmctrl -ir "$win" -e "0,$((MX+MW/2)),$MY,$((MW/2)),$MH"
    fi
    ;;
  *)
    echo "Usage: tile-cycle.sh {left|right}"
    exit 1
esac

# Mouse centered in the window
eval "$(xdotool getwindowgeometry --shell "$win")"
xdotool mousemove $((X + WIDTH/2)) $((Y + HEIGHT/2))
/bin/bash
# XFCE-Sway-style monitor focus (left/right monitor) + workspace range

eval "$(xdotool getmouselocation --shell)"

while read -r line; do
  [[ $line != *" connected "* ]] && continue
  [[ $line =~ ([0-9]+)x([0-9]+)\+([0-9]+)\+([0-9]+) ]] || continue
  W=${BASH_REMATCH[1]}
  H=${BASH_REMATCH[2]}
  X0=${BASH_REMATCH[3]}
  Y0=${BASH_REMATCH[4]}

  if (( X >= X0 && X < X0 + W )); then
    # left monitor → workspace 1 (0-based)
    wmctrl -s 0
  else
    # right monitor → workspace 5 (0-based)
    wmctrl -s 4
  fi
  exit 0
done < <(xrandr --query)

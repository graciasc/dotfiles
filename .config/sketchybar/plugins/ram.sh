#!/bin/bash

source "$HOME/.config/sketchybar/colors.sh"
# Total system-wide memory used percentage (100 - free %).
if [ "$SENDER" = "routine" ]; then
  USED=$(memory_pressure 2>/dev/null | awk -F': *' '/System-wide memory free percentage:/ { gsub(/%/,"",$2); printf "%d", 100 - $2 }')
  if [ -n "$USED" ]; then
    COLOR=$GREEN
    [ "$USED" -ge 75 ] && COLOR=$RED
    [ "$USED" -ge 50 ] && [ "$USED" -lt 75 ] && COLOR=$ORANGE
    sketchybar --set "$NAME" label="${USED}%" label.color=$COLOR
  fi
fi

#!/bin/bash

source "$HOME/.config/sketchybar/colors.sh"

PREV_COUNT=$(sketchybar --query $NAME 2>/dev/null | jq -r '.label.value // ""')

COUNT=$(brew outdated | wc -l | tr -d ' ')

COLOR=$RED

case "$COUNT" in
  [3-5][0-9]) COLOR=$ORANGE
  ;;
  [1-2][0-9]) COLOR=$YELLOW
  ;;
  [1-9]) COLOR=$WHITE
  ;;
  0) COLOR=$GREEN
     COUNT=􀆅
  ;;
esac

sketchybar --set $NAME label=$COUNT icon.color=$COLOR

# Bounce the label when the number of outdated packages changed
if [ "$PREV_COUNT" != "" ] && [ "$PREV_COUNT" != "$COUNT" ]; then
  sketchybar --animate tanh 15 --set $NAME label.y_offset=5 label.y_offset=0
fi

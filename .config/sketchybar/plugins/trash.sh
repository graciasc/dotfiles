#!/bin/bash

source "$HOME/.config/sketchybar/colors.sh"
update() {
  COUNT=$(ls -A ~/.Trash 2>/dev/null | wc -l | tr -d ' ')
  if [ "$COUNT" -gt 0 ]; then
    sketchybar --set "$NAME" icon="􀈎" icon.color=$WHITE label="$COUNT" label.drawing=on label.color=$WHITE
  else
    sketchybar --set "$NAME" icon="􀈎" icon.color=$GREY label.drawing=off
  fi
}

mouse_clicked() {
  COUNT=$(ls -A ~/.Trash 2>/dev/null | wc -l | tr -d ' ')
  if [ "$COUNT" -eq 0 ]; then
    sketchybar --set "$NAME" popup.drawing=off
    return
  fi

  sketchybar --set "$NAME" popup.horizontal=on popup.align=center popup.height=30 \
                              popup.background.border_width=2 popup.background.corner_radius=10 \
                              popup.background.color=$BACKGROUND_2 \
                              popup.drawing=toggle
  sketchybar --add item trash.empty popup.trash 2>/dev/null \
             --set trash.empty label="Empty Trash ($COUNT items)?" label.color=$WHITE \
             label.font="$FONT:Bold:12.0" icon.drawing=off padding_left=10 padding_right=10 \
             click_script='osascript -e "tell application \"Finder\" to empty trash"; sketchybar --set trash popup.drawing=off'
}

case "$SENDER" in
  "routine") update
  ;;
  "mouse.clicked") mouse_clicked
  ;;
esac

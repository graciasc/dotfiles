#!/bin/bash

wifi=(
  icon="􀙇"
  icon.font="$FONT:Regular:15.0"
  label.font="$FONT:Bold:10.0"
  padding_left=7
  padding_right=7
  updates=false
  script="$PLUGIN_DIR/wifi.sh"
)

sketchybar --add item wifi right           \
           --set wifi "${wifi[@]}"         \
           --subscribe wifi wifi_change mouse.clicked mouse.entered mouse.exited

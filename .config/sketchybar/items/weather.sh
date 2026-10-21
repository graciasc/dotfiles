#!/bin/bash

weather=(
  icon="􀌂"
  icon.font="$FONT:Regular:15.0"
  label.font="$FONT:Bold:11.0"
  padding_left=7
  padding_right=7
  width=80
  updates=false
  script="$PLUGIN_DIR/weather.sh"
)

sketchybar --add event weather_refresh

sketchybar --add item weather right        \
           --set weather "${weather[@]}"   \
           --subscribe weather weather_refresh mouse.clicked

#!/bin/bash

mic=(
  icon="􀊱"
  icon.font="$FONT:Regular:14.0"
  icon.color=$RED
  padding_left=7
  padding_right=7
  label.drawing=off
  update_freq=5
  script="$PLUGIN_DIR/mic.sh"
)

sketchybar --add item mic right \
           --set mic "${mic[@]}"

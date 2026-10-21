#!/bin/bash

trash=(
  icon="􀐷"
  icon.font="$FONT:Regular:15.0"
  icon.color=$GREY
  label.font="$FONT:Bold:11.0"
  label.color=$GREY
  padding_left=7
  padding_right=7
  update_freq=180
  script="$PLUGIN_DIR/trash.sh"
)

sketchybar --add item trash right \
           --set trash "${trash[@]}"

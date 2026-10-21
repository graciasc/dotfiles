#!/bin/bash

ram=(
  icon="􀫦"
  icon.font="$FONT:Regular:15.0"
  icon.color=$BLUE
  label.font="$FONT:Bold:11.0"
  label.color=$BLUE
  padding_left=7
  padding_right=7
  update_freq=4
  script="$PLUGIN_DIR/ram.sh"
)

sketchybar --add item ram right \
           --set ram "${ram[@]}"

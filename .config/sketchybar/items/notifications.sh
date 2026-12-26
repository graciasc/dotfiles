#!/bin/bash

notifications=(
  icon=$BELL
  icon.font="$FONT:Regular:16.0"
  icon.color=$YELLOW
  padding_left=7
  padding_right=7
  label.drawing=off
  click_script="$HOME/.config/sketchybar/helpers/toggle_nc"
  associated_display=active
)

sketchybar --add item notifications right \
           --set notifications "${notifications[@]}"

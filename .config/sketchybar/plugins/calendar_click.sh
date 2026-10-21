#!/bin/bash

# Right-click opens the Calendar app; other clicks toggle zen mode
# (previous behaviour of the calendar item).
if [ "$BUTTON" = "right" ]; then
  open -a Calendar
  exit 0
fi

exec "$HOME/.config/sketchybar/plugins/zen.sh"

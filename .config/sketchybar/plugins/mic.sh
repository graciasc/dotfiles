#!/bin/bash

source "$HOME/.config/sketchybar/colors.sh"
# Mic status: mutes/unmutes the microphone and reflects the state.
# Uses SwitchAudioSource if available, else AppleScript input volume.
update() {
  MUTED="false"
  if command -v SwitchAudioSource >/dev/null 2>&1; then
    MUTED=$(SwitchAudioSource -t input -c mute get 2>/dev/null || echo "false")
  else
    VOL=$(osascript -e 'input volume of (get volume settings)' 2>/dev/null)
    [ "$VOL" = "0" ] && MUTED="true"
  fi

  if [ "$MUTED" = "true" ]; then
    sketchybar --set "$NAME" icon="􀊲" icon.color=$RED label="MUTED" label.drawing=on label.color=$RED
  else
    sketchybar --set "$NAME" icon="􀊱" icon.color=$GREEN label.drawing=off
  fi
}

mouse_clicked() {
  if command -v SwitchAudioSource >/dev/null 2>&1; then
    STATE=$(SwitchAudioSource -t input -c mute get 2>/dev/null || echo "false")
    if [ "$STATE" = "true" ]; then
      SwitchAudioSource -t input -c mute unmute
    else
      SwitchAudioSource -t input -c mute mute
    fi
  else
    VOL=$(osascript -e 'input volume of (get volume settings)' 2>/dev/null)
    if [ "$VOL" = "0" ]; then
      osascript -e 'set volume input volume 50'
    else
      osascript -e 'set volume input volume 0'
    fi
  fi
  update
}

case "$SENDER" in
  "routine") update
  ;;
  "mouse.clicked") mouse_clicked
  ;;
esac

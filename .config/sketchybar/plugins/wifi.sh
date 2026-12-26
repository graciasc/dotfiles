#!/bin/bash

source "$HOME/.config/sketchybar/colors.sh"
update() {
  IP="$(ipconfig getifaddr en0 2>/dev/null)"
  if [ -n "$IP" ]; then
    SSID="$(ipconfig getsummary en0 2>/dev/null | awk -F ' SSID : ' '/ SSID : / {print $2; exit}')"
    [ -z "$SSID" ] && SSID="Connected"
    sketchybar --set "$NAME" icon="􀙇" icon.color=$BLUE label="$SSID" label.color=$BLUE
  else
    sketchybar --set "$NAME" icon="􀙈" icon.color=$GREY label="" 
  fi
}

mouse_clicked() {
  IP="$(ipconfig getifaddr en0 2>/dev/null)"
  if [ -z "$IP" ]; then
    sketchybar --set "$NAME" popup.drawing=off
    return
  fi

  SSID="$(ipconfig getsummary en0 2>/dev/null | awk -F ' SSID : ' '/ SSID : / {print $2; exit}')"
  IP_ADDR="$(ipconfig getifaddr en0)"

  sketchybar --set "$NAME" popup.horizontal=on popup.align=center \
                              popup.height=25 \
                              popup.background.border_width=2 \
                              popup.background.corner_radius=10 \
                              popup.background.color=$BACKGROUND_2 \
                              popup.y_offset=10 \
                              popup.drawing=toggle
  sketchybar --add item wifi.ssid popup.wifi 2>/dev/null \
             --set wifi.ssid label="SSID: $SSID" label.color=$WHITE label.font="$FONT:Bold:12.0" icon.drawing=off width=100
  sketchybar --add item wifi.ip popup.wifi 2>/dev/null \
             --set wifi.ip label="IP: $IP_ADDR" label.color=$WHITE label.font="$FONT:Bold:12.0" icon.drawing=off width=100
}

mouse_entered() {
  sketchybar --set "$NAME" popup.drawing=on
}

mouse_exited() {
  sketchybar --set "$NAME" popup.drawing=off
}

case "$SENDER" in
  "wifi_change") update
  ;;
  "mouse.clicked") mouse_clicked
  ;;
  "mouse.entered") mouse_entered
  ;;
  "mouse.exited") mouse_exited
  ;;
esac

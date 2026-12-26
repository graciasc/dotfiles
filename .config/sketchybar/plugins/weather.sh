#!/bin/bash

source "$HOME/.config/sketchybar/colors.sh"
# Open-Meteo weather: no API key needed
get_weather() {
  # Geolocate by public IP
  LOC=$(curl -s --max-time 6 "http://ip-api.com/json/?fields=lat,lon" 2>/dev/null)
  LAT=$(echo "$LOC" | jq -r '.lat // empty')
  LON=$(echo "$LOC" | jq -r '.lon // empty')
  [ -z "$LAT" ] || [ -z "$LON" ] && return 1

  W=$(curl -s --max-time 8 "https://api.open-meteo.com/v1/forecast?latitude=${LAT}&longitude=${LON}&current=temperature_2m,weather_code&temperature_unit=fahrenheit&timezone=auto" 2>/dev/null)
  TEMP=$(echo "$W" | jq -r '.current.temperature_2m // empty')
  CODE=$(echo "$W" | jq -r '.current.weather_code // empty')
  [ -z "$TEMP" ] || [ -z "$CODE" ] && return 1

  case "$CODE" in
    0) ICON="􀏕"; DESC="Clear" ;;
    1|2) ICON="􀍒"; DESC="Partly Cloudy" ;;
    3) ICON="􀌈"; DESC="Cloudy" ;;
    45|48) ICON="􀄳"; DESC="Fog" ;;
    51|53|55) ICON="􀋬"; DESC="Drizzle" ;;
    56|57) ICON="􀋬"; DESC="Freezing Drizzle" ;;
    61|63|65) ICON="􁐛"; DESC="Rain" ;;
    66|67) ICON="􁐛"; DESC="Freezing Rain" ;;
    71|73|75|77) ICON="􁐥"; DESC="Snow" ;;
    80|81|82) ICON="􁐛"; DESC="Rain Showers" ;;
    85|86) ICON="􁐥"; DESC="Snow Showers" ;;
    95|96|99) ICON="⚡"; DESC="Thunderstorm" ;;
    *) ICON="􀌂"; DESC="Unknown" ;;
  esac

  echo "$ICON|${TEMP}°F|$DESC"
}

update() {
  DATA=$(get_weather) || DATA=""
  IFS='|' read -r ICON TEMP DESC <<< "${DATA:-}"
  if [ -z "$ICON" ]; then
    ICON="􀌂"; TEMP="--"; DESC="Offline"
  fi

  COLOR=$GREEN
  T=${TEMP%°F}
  if [ "$T" != "--" ]; then
    [ "$T" -ge 86 ] 2>/dev/null && COLOR=$RED
    [ "$T" -ge 77 ] 2>/dev/null && [ "$T" -lt 86 ] && COLOR=$ORANGE
  fi

  sketchybar --set "$NAME" icon="$ICON" icon.color=$COLOR label="$TEMP" label.color=$WHITE
}

mouse_clicked() {
  DATA=$(get_weather)
  IFS='|' read -r ICON TEMP DESC <<< "${DATA:-}"
  [ -z "$ICON" ] && { ICON="􀌂"; TEMP="--"; DESC="Failed to fetch"; }

  sketchybar --set "$NAME" popup.horizontal=on popup.align=center popup.height=30 \
                              popup.background.border_width=2 popup.background.corner_radius=10 \
                              popup.background.color=$BACKGROUND_2 \
                              popup.drawing=toggle
  sketchybar --add item weather.info popup.weather 2>/dev/null \
             --set weather.info label="$TEMP · $DESC" label.color=$WHITE label.font="$FONT:Bold:14.0" \
             icon.drawing=off width=180 padding_left=10 padding_right=10
}

case "$SENDER" in
  "routine"|"weather_refresh") update
  ;;
  "mouse.clicked") mouse_clicked
  ;;
esac

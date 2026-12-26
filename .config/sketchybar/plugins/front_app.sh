#!/bin/bash

source "$CONFIG_DIR/plugins/icon_map_fn.sh"

update() {
  FRONT_ASN=$(lsappinfo front | head -1 | awk '{print $1}')
  INFO=$(lsappinfo info -only name "$FRONT_ASN" 2>/dev/null | head -1 | sed -E 's/^"([^"]+)".*/\1/')
  __icon_map "$INFO"

  sketchybar --set "$NAME" icon="${icon_result:-:default:}" label="$INFO"
}

case "$SENDER" in
  "front_app_switched"|"forced") update
  ;;
esac

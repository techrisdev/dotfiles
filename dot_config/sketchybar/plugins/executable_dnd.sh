#!/bin/bash

source "$CONFIG_DIR/colors.sh"

SKETCHYBAR="/opt/homebrew/bin/sketchybar"
JQ="/opt/homebrew/bin/jq"
DB="$HOME/Library/DoNotDisturb/DB/Assertions.json"
ON_COLOR=0xff88c0d0
OFF_COLOR=$FG

is_on() {
  # Full disk accesss in privacy settings for sketchybar must be enabled!
  "$JQ" -e '[.data[].storeAssertionRecords[]?] | length > 0' "$DB" >/dev/null 2>&1
}

if [ "$1" = "toggle" ]; then
  if is_on; then
    # Shourtcuts must be created before this script works
    /usr/bin/shortcuts run "DND Off"
  else
    /usr/bin/shortcuts run "DND On"
  fi
  sleep 0.5
fi

if is_on; then
  "$SKETCHYBAR" --set dnd icon.color=$ON_COLOR
else
  "$SKETCHYBAR" --set dnd icon.color=$OFF_COLOR
fi

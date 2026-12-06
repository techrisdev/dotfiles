#!/bin/bash

SKETCHYBAR="/opt/homebrew/bin/sketchybar"
RIFT="/opt/homebrew/bin/rift-cli"
JQ="/opt/homebrew/bin/jq"

# Fast path: the workspace name comes with the event from rift.toml
case "$RIFT_WORKSPACE_NAME" in
  Browser) FOCUSED=0 ;;
  Coding)  FOCUSED=1 ;;
  Music)   FOCUSED=2 ;;
  Chat)    FOCUSED=3 ;;
  *)
    # Fallback (startup, system_woke, unknown name): ask Rift
    FOCUSED=$("$RIFT" query workspaces | "$JQ" -r 'map(select(.is_focused))[0].index // -1')
    ;;
esac

args=()
for i in 1 2 3 4; do
  if [ "$((i - 1))" = "$FOCUSED" ]; then
    args+=(--set "ws.$i"
           background.drawing=on
           background.color=0xff5e81ac
           background.border_color=0xff81a1c1
           background.border_width=1
           icon.color=0xffeceff4)
  else
    args+=(--set "ws.$i"
           background.drawing=on
           background.color=0xff3b4252
           background.border_color=0xff4c566a
           background.border_width=1
           icon.color=0xffd8dee9)
  fi
done

"$SKETCHYBAR" "${args[@]}"

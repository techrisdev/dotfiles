
#!/bin/bash

FOCUSED=$(/opt/homebrew/bin/aerospace list-workspaces --focused)

for i in 1 2 3 4; do
  if [ "$FOCUSED" = "$i" ]; then
    sketchybar --set "ws.$i" \
      background.drawing=on \
      background.color=0xff5e81ac \
      background.border_color=0xff81a1c1 \
      background.border_width=1 \
      icon.color=0xffeceff4
  else
    sketchybar --set "ws.$i" \
      background.drawing=on \
      background.color=0x003b4252 \
      background.border_color=0xff4c566a \
      background.border_width=1 \
      icon.color=0xffd8dee9
  fi
done

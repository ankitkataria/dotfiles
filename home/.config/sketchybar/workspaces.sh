#!/bin/bash
# Redraw the workspaces: show those that are focused or have windows, with an icon for each app.
focused=$(aerospace list-workspaces --focused) || exit 0
# One line per app in each workspace: workspace|bundle id|window id
windows=$(aerospace list-windows --all --format '%{workspace}|%{app-bundle-id}|%{window-id}' |
  sort -t'|' -k2,2 -k3,3n | awk -F'|' '!seen[$1 FS $2]++') || exit 0

args=()
for ws in 1 2 3 4 5 6 7 8 9 10; do
  n=0
  while IFS='|' read -r w app id; do
    [ "$w" = "$ws" ] && [ "$n" -lt 8 ] || continue
    n=$((n + 1))
    args+=(--set "ws.$ws.$n" drawing=on background.image="app.$app" click_script="aerospace focus --window-id $id")
  done <<<"$windows"
  for ((i = n + 1; i <= 8; i++)); do args+=(--set "ws.$ws.$i" drawing=off); done

  if [ "$ws" = "$focused" ]; then
    args+=(--set "ws.$ws" drawing=on background.color=0xff3465a4 icon.color=0xffffffff)
  elif [ "$n" -gt 0 ]; then
    args+=(--set "ws.$ws" drawing=on background.color=0x00000000 icon.color=0xffbabdb9)
  else
    args+=(--set "ws.$ws" drawing=off)
  fi
done
sketchybar "${args[@]}"

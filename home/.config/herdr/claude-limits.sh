#!/bin/bash
# Prints Claude's 5-hour and weekly usage with reset times, for herdr's
# tab_bar_right. Data is written by claude-statusline.sh.
cache="${CLAUDE_LIMITS_CACHE:-$HOME/.cache/herdr/claude-limits.json}"
[ -s "$cache" ] || { echo "claude limits: waiting"; exit 0; }
jq -r '
  def left: (. / 60 | floor) as $m
    | if $m >= 1440 then "\($m / 1440 | floor)d\($m % 1440 / 60 | floor)h"
      elif $m >= 60 then "\($m / 60 | floor)h\($m % 60)m"
      else "\($m)m" end;
  def show($name): if . == null then empty
    elif .resets_at <= now then "\($name) reset"
    else "\($name) " + (if .used_percentage >= 100 then "FULL" else "\(.used_percentage | round)%" end)
      + " ↻" + (.resets_at - now | left) end;
  [(.five_hour | show("5h")), (.seven_day | show("week"))] | join(" · ")' "$cache"

#!/bin/bash
# Claude Code statusLine command. Prints nothing itself; it feeds herdr:
#   - context usage -> $ctx_* tokens on this pane's row in the agents sidebar
#   - rate limits   -> cache file rendered by claude-limits.sh (top-right bar)
input=$(cat)
cache="${CLAUDE_LIMITS_CACHE:-$HOME/.cache/herdr/claude-limits.json}"

# Idle sessions re-send old numbers, so per window keep the latest reset time,
# then the highest usage (usage only grows within a window).
limits=$(jq -c '.rate_limits // {} | {five_hour, seven_day}
  | with_entries(select(.value.resets_at != null and .value.used_percentage != null))' <<<"$input")
if [ -n "$limits" ] && [ "$limits" != "{}" ]; then
  mkdir -p "$(dirname "$cache")"
  old=$(jq -c . "$cache" 2>/dev/null) || old=
  tmp=$(mktemp "$cache.XXXXXX") &&
    jq -n --argjson new "$limits" --argjson old "${old:-null}" '
      ($old // {}) as $o
      | reduce ($new | to_entries[]) as $e ($o;
          .[$e.key] = ([$o[$e.key], $e.value] | map(select(. != null))
            | max_by([(.resets_at / 60 | round), .used_percentage])))' >"$tmp" &&
    mv -f "$tmp" "$cache" || rm -f "$tmp"
fi

[ "$HERDR_ENV" = 1 ] && [ -n "$HERDR_PANE_ID" ] || exit 0

# Exactly one of the three tokens is set; config.toml gives each its colour.
read -r level text < <(jq -r '.context_window // {}
  | if .used_percentage == null then "none" else
      (.used_percentage | round) as $p
      | ([[($p / 12.5 | round), 0] | max, 8] | min) as $n
      | (if $p >= 80 then "crit" elif $p >= 60 then "warn" else "ok" end)
        + " ctx " + ("▓" * $n // "") + ("░" * (8 - $n) // "")
        + " \($p)% \((.total_input_tokens // 0) / 1000 | round)k"
    end' <<<"$input")

args=()
for l in ok warn crit; do
  if [ "$l" = "$level" ]; then args+=(--token "ctx_$l=$text"); else args+=(--clear-token "ctx_$l"); fi
done
"${HERDR_BIN_PATH:-herdr}" pane report-metadata "$HERDR_PANE_ID" \
  --source user:claude-context "${args[@]}" >/dev/null 2>&1
exit 0

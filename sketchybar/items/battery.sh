#!/usr/bin/env bash
## ─────────────────────────────────────────────────────────────────────────────
## Displays the battery charge, updated every:
## * 10 minutes
## * when the computer comes back from sleep
## * when the battery charge signals a change
## ─────────────────────────────────────────────────────────────────────────────

# sketchybar --add item battery right
# sketchybar --set battery update_freq=600 script="${CONFIG_DIR}/plugins/battery.sh"
# sketchybar --subscribe battery system_woke power_source_change

COLOR="${_SSDF_CM_BLUE}"

sketchybar --add item battery right \
  --set battery \
  update_freq=60 \
  icon.color="$COLOR" \
  icon.padding_left=20 \
  label.padding_right=20 \
  label.color="$COLOR" \
  background.height=40 \
  background.corner_radius=15 \
  background.padding_right=5 \
  background.border_width=2 \
  background.border_color="$COLOR" \
  background.color="${_SSDF_CM_MANTLE}" \
  background.drawing=on \
  script="$CONFIG_DIR/plugins/power.sh" \
  --subscribe battery power_source_change

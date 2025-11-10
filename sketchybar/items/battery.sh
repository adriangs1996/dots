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

sketchybar --add item bat-sep right \
  --set bat-sep \
  icon.font="JetBrainsMono Nerd Font:Normal:40.0" \
  icon="/" \
  icon.color="$COLOR"

sketchybar --add item battery right \
  --set battery \
  update_freq=60 \
  icon.color="$COLOR" \
  label.color="$COLOR" \
  script="$CONFIG_DIR/plugins/power.sh" \
  --subscribe battery power_source_change

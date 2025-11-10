#!/usr/bin/env bash

COLOR="${_SSDF_CM_TEAL}"

sketchybar --add item calendar-sep right \
  --set calendar-sep \
  icon.font="JetBrainsMono Nerd Font:Normal:40.0" \
  icon="/" \
  icon.color="$COLOR"

sketchybar --add item calendar right \
  --set calendar update_freq=15 \
  icon.color="$COLOR" \
  label.color="$COLOR" \
  script="$CONFIG_DIR/plugins/date.sh"

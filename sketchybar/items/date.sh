#!/usr/bin/env bash

COLOR="${_SSDF_CM_TEAL}"

sketchybar --add item calendar right \
  --set calendar update_freq=15 \
  icon.color="$COLOR" \
  icon.padding_left=20 \
  label.color="$COLOR" \
  label.padding_right=20 \
  background.height=40 \
  background.corner_radius=15 \
  background.padding_right=5 \
  background.border_width=2 \
  background.border_color="$COLOR" \
  background.color="${_SSDF_CM_MANTLE}" \
  background.drawing=on \
  script="$CONFIG_DIR/plugins/date.sh"

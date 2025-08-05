#!/usr/bin/env bash

COLOR="${_SSDF_CM_MAUVE}"

sketchybar --add item clock right \
  --set clock update_freq=1 \
  icon.padding_left=20 \
  icon.color="$COLOR" \
  icon="" \
  label.color="$COLOR" \
  label.padding_right=20 \
  align=center \
  background.height=40 \
  background.corner_radius=15 \
  background.padding_right=2 \
  background.border_width=2 \
  background.border_color="$COLOR" \
  background.color="${_SSDF_CM_MANTLE}" \
  background.drawing=on \
  script="$CONFIG_DIR/plugins/clock.sh"

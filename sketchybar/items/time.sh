#!/usr/bin/env bash

COLOR="${_SSDF_CM_MAUVE}"

sketchybar --add item clock right \
  --set clock update_freq=1 \
  icon.color="$COLOR" \
  icon="" \
  label.color="$COLOR" \
  label.padding_right=20 \
  align=center \
  script="$CONFIG_DIR/plugins/clock.sh"

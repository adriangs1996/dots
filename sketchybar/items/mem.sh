#!/usr/bin/env bash

source "${CONFIG_DIR}/theme/catppuccin.sh"

COLOR="${_SSDF_CM_RED}"
COLOR_CPU="${_SSDF_CM_GREEN}"

sketchybar --add item mem-sep right \
  --set mem-sep \
  icon.font="JetBrainsMono Nerd Font:Normal:40.0" \
  icon="/" \
  icon.color="$COLOR"

sketchybar --add item mem right \
  --set mem \
  update_freq=2 \
  icon.color="$COLOR" \
  icon.padding_left=20 \
  label.color="$COLOR" \
  script="$CONFIG_DIR/plugins/mem.sh"

sketchybar --add item disk-sep right \
  --set disk-sep \
  icon.font="JetBrainsMono Nerd Font:Normal:40.0" \
  icon="/" \
  icon.color="$COLOR_CPU"

sketchybar --add item disk right \
  --set disk \
  update_freq=30 \
  icon.color="$COLOR_CPU" \
  icon.padding_left=20 \
  label.color="$COLOR_CPU" \
  script="$CONFIG_DIR/plugins/disk.sh"

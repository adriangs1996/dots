#!/usr/bin/env bash

source "${CONFIG_DIR}/theme/current.sh"

sketchybar --add item datetime right \
  --set datetime \
    update_freq=30 \
    icon="󰃰" \
    icon.font="JetBrainsMono Nerd Font:Bold:17.0" \
    icon.color="${_SSDF_CM_BLUE}" \
    icon.padding_left=10 \
    icon.padding_right=6 \
    label="--- -- ---  --:--" \
    label.font="JetBrainsMono Nerd Font:Bold:12.0" \
    label.color="${_SSDF_CM_SUBTEXT_1}" \
    label.padding_left=0 \
    label.padding_right=12 \
    background.drawing=on \
    background.height=32 \
    background.corner_radius=16 \
    background.color="${_SSDF_CM_MANTLE_LIGHTER}" \
    background.border_width=0 \
    script="${CONFIG_DIR}/plugins/datetime.sh" \
    click_script="open -a Calendar"

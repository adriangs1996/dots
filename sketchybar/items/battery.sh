#!/usr/bin/env bash

source "${CONFIG_DIR}/theme/current.sh"

sketchybar --add item battery right \
  --set battery \
    update_freq=30 \
    icon="" \
    icon.font="JetBrainsMono Nerd Font:Bold:18.0" \
    icon.color="${_SSDF_CM_GREEN}" \
    icon.padding_left=10 \
    icon.padding_right=6 \
    label="--%" \
    label.font="JetBrainsMono Nerd Font:Bold:12.0" \
    label.color="${_SSDF_CM_SUBTEXT_1}" \
    label.padding_left=0 \
    label.padding_right=12 \
    background.drawing=on \
    background.height=32 \
    background.corner_radius=16 \
    background.color="${_SSDF_CM_MANTLE_LIGHTER}" \
    background.border_width=0 \
    background.border_color="${_SSDF_CM_SURFACE_2}" \
    popup.align=right \
    popup.background.color="${_SSDF_CM_MANTLE_LIGHTER}" \
    popup.background.corner_radius=10 \
    popup.background.border_width=1 \
    popup.background.border_color="${_SSDF_CM_SURFACE_2}" \
    popup.blur_radius=20 \
    script="$CONFIG_DIR/plugins/battery.sh" \
    click_script="sketchybar --set battery popup.drawing=toggle" \
    --subscribe battery power_source_change system_woke

battery_popup=(
  background.color="${TRANSPARENT}"
  background.corner_radius=7
  background.height=28
  width=205
  icon.font="JetBrainsMono Nerd Font:Bold:14.0"
  icon.color="${_SSDF_CM_SUBTEXT_0}"
  icon.padding_left=10
  icon.padding_right=6
  label.font="JetBrainsMono Nerd Font:Bold:12.0"
  label.color="${_SSDF_CM_SUBTEXT_1}"
  label.padding_left=0
  label.padding_right=10
)

sketchybar --add item battery.source popup.battery \
  --set battery.source "${battery_popup[@]}" \
    icon="" \
    label="Power source"

sketchybar --add item battery.time popup.battery \
  --set battery.time "${battery_popup[@]}" \
    icon="" \
    label="Time remaining"

sketchybar --add item battery.cycles popup.battery \
  --set battery.cycles "${battery_popup[@]}" \
    icon="󰑓" \
    label="Cycle count"

sketchybar --add item battery.health popup.battery \
  --set battery.health "${battery_popup[@]}" \
    icon="" \
    label="Battery health"

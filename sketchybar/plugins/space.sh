#!/usr/bin/env bash

source "${CONFIG_DIR}/theme/current.sh"

# The $SELECTED variable is available for space components and indicates if
# the space invoking this script (with name: $NAME) is currently selected:
# https://felixkratz.github.io/SketchyBar/config/components#space----associate-mission-control-spaces-with-an-item
#

FOCUSED_WORKSPACE=$(aerospace list-workspaces --focused)
used_spaces=$(aerospace list-workspaces --monitor focused --empty no)

if [ "$1" = "$FOCUSED_WORKSPACE" ]; then
  icon="󰮯"
  color="${_SSDF_CM_YELLOW}"
elif [[ ${used_spaces[@]} =~ "$1" ]]; then
  icon="󰊠"
  color="${_SSDF_CM_MAUVE}"
else
  icon="󰊠"
  color="${_SSDF_CM_BLUE}"
fi

sketchybar --set "$NAME" icon="$icon" icon.color="$color"

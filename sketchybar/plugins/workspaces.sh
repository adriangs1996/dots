#!/usr/bin/env bash
## ─────────────────────────────────────────────────────────────────────────────
## ☕ Theme: homemade Catpuccin Machiatto
## ─────────────────────────────────────────────────────────────────────────────
source "${CONFIG_DIR}/theme/catppuccin.sh"

## ─────────────────────────────────────────────────────────────────────────────
## If the AeroSpace Workspace is the one in focus, then highlight it.
## ─────────────────────────────────────────────────────────────────────────────
_SSDF_WS_ID=$1
_SSDF_WS_FOCUSED="${FOCUSED_WORKSPACE}"
if [[ -z "${_SSDF_WS_FOCUSED}" ]]; then
  _SSDF_WS_FOCUSED=$(aerospace list-workspaces --focused)
fi

if [ "${_SSDF_WS_ID}" = "${_SSDF_WS_FOCUSED}" ]; then
  sketchybar --animate tanh 5 --set $NAME icon="" icon.color="${_SSDF_CM_RED}"
else
  sketchybar --animate tanh 5 --set $NAME icon="$_SSDF_WS_ID" background.drawing=off icon.color="${_SSDF_CM_SUBTEXT_0}"
fi

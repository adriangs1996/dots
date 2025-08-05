# WORKSPACES=$(aerospace list-workspaces --monitor focused)
# for space_id in $(aerospace list-workspaces --monitor focused); do
#   space=(
#     icon="󰊠"
#     space="$space_id"
#     display="$(((monitor % 2) + 1))"
#     icon.padding_left=7
#     icon.padding_right=7
#     background.color=0x9b9B9B9B
#     icon.color=0xff9ccfd8
#     background.corner_radius=5
#     background.height=25
#     background.drawing=off
#     label.drawing=off
#     script="$PLUGIN_DIR/space.sh $space_id"
#     click_script="aerospace workspace $space_id"
#   )
#   sketchybar --add space space."$space_id" left \
#     --subscribe space."$space_id" aerospace_workspace_change \
#     --set space."$space_id" "${space[@]}"
# done

sketchybar --add event aerospace_workspace_change

_ssdf_ws_icon() {
  case "$1" in
  1) printf "" ;; # Terminal
  2) printf "" ;; # IDE
  3) printf "" ;; # IDE
  4) printf "" ;; # Testing
  5) printf "󰺷" ;; # Browser
  6) printf "" ;; # Communication
  7) printf "" ;; # Music
  *) printf "" ;;
  esac
}

for _SSDF_WS_ID in $(aerospace list-workspaces --all); do
  _SSDF_WS_ICON=$(_ssdf_ws_icon "${_SSDF_WS_ID}")

  sketchybar --add item "workspace.${_SSDF_WS_ID}" left
  sketchybar --subscribe "workspace.${_SSDF_WS_ID}" aerospace_workspace_change
  sketchybar --set "workspace.${_SSDF_WS_ID}" \
    label.drawing=off \
    icon.padding_left=20 \
    icon.padding_right=20 \
    background.padding_left=-5 \
    background.padding_right=-5 \
    icon="${_SSDF_WS_ID}" \
    script="${CONFIG_DIR}/plugins/workspaces.sh ${_SSDF_WS_ID}"
done

sketchybar --add bracket spaces '/workspace.*/' \
  --set spaces background.border_width=2 \
  background.border_color="${_SSDF_CM_BLUE}" \
  background.corner_radius=15 \
  background.color="${_SSDF_CM_MANTLE}" \
  background.height=40 \
  background.drawing=on

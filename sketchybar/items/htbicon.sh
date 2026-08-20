#!/usr/bin/env bash

htbicon=(
  icon=""
  icon.color="0xff60d199"
  icon.font="Hack Nerd Font:Bold:35.0"
  label.drawing=off
  click_script="open -a launchpad"
  icon.padding_left=5
)

sketchybar --add item htbicon left --set htbicon "${htbicon[@]}"

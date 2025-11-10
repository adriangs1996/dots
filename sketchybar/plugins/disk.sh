#!/usr/bin/env bash

sketchybar --set "$NAME" icon=" " label="$(df -Pkh / | sed 1d | grep -v used | awk '{ print $4 "\t" }')"

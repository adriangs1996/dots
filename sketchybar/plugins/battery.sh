#!/usr/bin/env bash

source "${CONFIG_DIR}/theme/current.sh"

BATTERY_INFO="$(pmset -g batt 2>/dev/null)"
BATTERY_LINE="$(printf "%s\n" "$BATTERY_INFO" | grep "InternalBattery" | head -n 1)"

if [[ -z "$BATTERY_LINE" ]]; then
  sketchybar --set "$NAME" drawing=off
  exit 0
fi

PERCENTAGE="$(printf "%s\n" "$BATTERY_LINE" | grep -Eo "[0-9]+%" | head -n 1 | tr -d "%")"
STATUS="$(printf "%s\n" "$BATTERY_LINE" | awk -F'; *' '{ print $2 }' | xargs)"
TIME_REMAINING="$(printf "%s\n" "$BATTERY_LINE" | awk -F'; *' '{ print $3 }' | sed 's/ remaining.*//; s/^ *//; s/ *$//')"
POWER_SOURCE="$(printf "%s\n" "$BATTERY_INFO" | sed -n "s/^Now drawing from '\(.*\)'/\1/p")"

if [[ -z "$PERCENTAGE" ]]; then
  exit 0
fi

case "$PERCENTAGE" in
  9[0-9] | 100)
    ICON=""
    ACCENT="${_SSDF_CM_GREEN}"
    ;;
  [6-8][0-9])
    ICON=""
    ACCENT="${_SSDF_CM_TEAL}"
    ;;
  [3-5][0-9])
    ICON=""
    ACCENT="${_SSDF_CM_YELLOW}"
    ;;
  [1-2][0-9])
    ICON=""
    ACCENT="${_SSDF_CM_PEACH}"
    ;;
  *)
    ICON=""
    ACCENT="${_SSDF_CM_RED}"
    ;;
esac

STATUS_LABEL="$STATUS"
SOURCE_ICON=""
if [[ "$POWER_SOURCE" == "AC Power" || "$STATUS" == "charging" ]]; then
  ICON=""
  ACCENT="${_SSDF_CM_GREEN}"
  SOURCE_ICON=""
  STATUS_LABEL="charging"
elif [[ "$STATUS" == "charged" ]]; then
  STATUS_LABEL="charged"
fi

if [[ "$STATUS_LABEL" == "discharging" && -n "$TIME_REMAINING" && "$TIME_REMAINING" != "no estimate" ]]; then
  LABEL="${PERCENTAGE}%  ${TIME_REMAINING}"
elif [[ "$STATUS_LABEL" == "charged" ]]; then
  LABEL="${PERCENTAGE}%  full"
else
  LABEL="${PERCENTAGE}%"
fi

IOREG="$(ioreg -rn AppleSmartBattery 2>/dev/null)"
CYCLE_COUNT="$(printf "%s\n" "$IOREG" | awk -F'= ' '/^[[:space:]]+"CycleCount" =/ { gsub(/[^0-9]/, "", $2); print $2; exit }')"
RAW_MAX_CAPACITY="$(printf "%s\n" "$IOREG" | awk -F'= ' '/^[[:space:]]+"AppleRawMaxCapacity" =/ { gsub(/[^0-9]/, "", $2); print $2; exit }')"
DESIGN_CAPACITY="$(printf "%s\n" "$IOREG" | awk -F'= ' '/^[[:space:]]+"DesignCapacity" =/ { gsub(/[^0-9]/, "", $2); print $2; exit }')"

HEALTH_LABEL="Health unavailable"
if [[ -n "$RAW_MAX_CAPACITY" && -n "$DESIGN_CAPACITY" && "$DESIGN_CAPACITY" -gt 0 ]]; then
  HEALTH_LABEL="$((RAW_MAX_CAPACITY * 100 / DESIGN_CAPACITY))% health"
fi

SOURCE_LABEL="${POWER_SOURCE:-Unknown source}"
TIME_LABEL="No time estimate"
if [[ "$STATUS_LABEL" == "charging" ]]; then
  TIME_LABEL="Charging"
elif [[ "$STATUS_LABEL" == "charged" ]]; then
  TIME_LABEL="Fully charged"
elif [[ -n "$TIME_REMAINING" && "$TIME_REMAINING" != "no estimate" ]]; then
  TIME_LABEL="${TIME_REMAINING} remaining"
fi

CYCLE_LABEL="Cycle count unavailable"
if [[ -n "$CYCLE_COUNT" ]]; then
  CYCLE_LABEL="${CYCLE_COUNT} cycles"
fi

sketchybar --set "$NAME" \
  drawing=on \
  icon="$ICON" \
  icon.color="$ACCENT" \
  label="$LABEL" \
  label.color="${_SSDF_CM_SUBTEXT_1}"

sketchybar --set battery.source \
  icon="$SOURCE_ICON" \
  icon.color="$ACCENT" \
  label="$SOURCE_LABEL"

sketchybar --set battery.time \
  icon.color="$ACCENT" \
  label="$TIME_LABEL"

sketchybar --set battery.cycles \
  icon.color="${_SSDF_CM_MAUVE}" \
  label="$CYCLE_LABEL"

sketchybar --set battery.health \
  icon.color="${_SSDF_CM_GREEN}" \
  label="$HEALTH_LABEL"

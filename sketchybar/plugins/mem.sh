#!/usr/bin/env bash

# Get memory usage in GiB format
TOTAL_MEM=$(sysctl -n hw.memsize)
TOTAL_MEM_GB=$(echo "scale=0; $TOTAL_MEM / 1073741824" | bc)

# Get page size from vm_stat (16384 on Apple Silicon, 4096 on Intel)
PAGE_SIZE=$(vm_stat | head -1 | grep -o '[0-9]\+')

# Parse vm_stat pages
VMSTAT=$(vm_stat)
PAGES_WIRED=$(echo "$VMSTAT" | awk '/Pages wired down/{print $4+0}')
PAGES_ACTIVE=$(echo "$VMSTAT" | awk '/Pages active/{print $3+0}')
PAGES_COMPRESSED=$(echo "$VMSTAT" | awk '/Pages occupied by compressor/{print $5+0}')

# Used = active + wired (matches btop — compressed treated as reclaimable)
USED_PAGES=$((PAGES_ACTIVE + PAGES_WIRED))
USED_BYTES=$((USED_PAGES * PAGE_SIZE))
USED_GB=$(echo "scale=2; $USED_BYTES / 1073741824" | bc)

sketchybar --set "$NAME" label="${USED_GB}/${TOTAL_MEM_GB} GiB"

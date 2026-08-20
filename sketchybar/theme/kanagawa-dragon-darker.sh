#!/usr/bin/env bash
# ──────────────────────────────────────────────────────────────────────────────
# Kanagawa Dragon Theme for SketchyBar
# Based on rebelot/kanagawa.nvim
# Low-glare earthy accents on a near-black base.
# ──────────────────────────────────────────────────────────────────────────────

# ACCENT COLORS (Kanagawa Dragon palette)
export _SSDF_CM_ROSEWATER=0xffc5c9c5  # dragonWhite
export _SSDF_CM_FLAMINGO=0xff9e9b93   # dragonGray2
export _SSDF_CM_PINK=0xffa292a3       # dragonPink
export _SSDF_CM_MAUVE=0xff8992a7      # dragonViolet
export _SSDF_CM_RED=0xffc4746e        # dragonRed
export _SSDF_CM_MAROON=0xffc4746e     # dragonRed
export _SSDF_CM_PEACH=0xffb6927b      # dragonOrange
export _SSDF_CM_YELLOW=0xffc4b28a     # dragonYellow
export _SSDF_CM_GREEN=0xff87a987      # dragonGreen
export _SSDF_CM_TEAL=0xff8ea4a2       # dragonAqua
export _SSDF_CM_SKY=0xff949fb5        # dragonTeal
export _SSDF_CM_SAPPHIRE=0xff8ba4b0   # dragonBlue2
export _SSDF_CM_BLUE=0xff658594       # dragonBlue
export _SSDF_CM_LAVENDER=0xff8992a7   # dragonViolet

# LEGACY ALIASES (backwards compatibility)
export _SSDF_CM_PURPLE=$_SSDF_CM_MAUVE
export _SSDF_CM_VIOLET=$_SSDF_CM_MAUVE
export _SSDF_CM_MAGENTA=$_SSDF_CM_PINK
export _SSDF_CM_CYAN=$_SSDF_CM_SKY
export _SSDF_CM_ORANGE=$_SSDF_CM_PEACH
export _SSDF_CM_CORAL=$_SSDF_CM_RED
export _SSDF_CM_ROSE=$_SSDF_CM_ROSEWATER
export _SSDF_CM_FROST=$_SSDF_CM_SAPPHIRE
export _SSDF_CM_MINT=$_SSDF_CM_GREEN
export _SSDF_CM_SAGE=$_SSDF_CM_GREEN
export _SSDF_CM_AQUA=$_SSDF_CM_TEAL
export _SSDF_CM_SEAFOAM=$_SSDF_CM_TEAL
export _SSDF_CM_GOLD=$_SSDF_CM_YELLOW
export _SSDF_CM_AMBER=$_SSDF_CM_YELLOW

# FOREGROUND COLORS
export _SSDF_CM_SUBTEXT_1=0xffc5c9c5 # Primary text (dragonWhite)
export _SSDF_CM_SUBTEXT_0=0xff9e9b93 # Secondary text (dragonGray2)
export _SSDF_CM_OVERLAY_1=0xff7a8382 # Muted text (dragonGray3)
export _SSDF_CM_OVERLAY_0=0xff625e5a # Disabled text (dragonBlack6)
export _SSDF_CM_SURFACE_2=0xff393836 # Borders, separators (dragonBlack5)
export _SSDF_CM_SURFACE_1=0xff282727 # Selections, highlights (dragonBlack4)
export _SSDF_CM_SURFACE_0=0xff1d1c19 # Panels, sidebars (dragonBlack2)

# BACKGROUND COLORS
export _SSDF_CM_MANTLE=0xdd181616         # Base with transparency (dragonBlack3)
export _SSDF_CM_MANTLE_LIGHT=0xff181616   # Base (dragonBlack3)
export _SSDF_CM_MANTLE_LIGHTER=0xff282727 # Surface (dragonBlack4)

# WORKSPACE DOT COLORS
export _SSDF_WS_BLUE=0xff8ba4b0  # dragonBlue2
export _SSDF_WS_CYAN=0xff8ea4a2  # dragonAqua
export _SSDF_WS_MAUVE=0xffa292a3 # dragonPink
export _SSDF_WS_GREEN=0xff87a987 # dragonGreen

# Legacy workspace aliases
export _SSDF_WS_TEAL=$_SSDF_WS_CYAN
export _SSDF_WS_PURPLE=$_SSDF_WS_MAUVE
export _SSDF_WS_MAGENTA=$_SSDF_WS_MAUVE
export _SSDF_WS_ORANGE=$_SSDF_CM_PEACH
export _SSDF_WS_ROSE=$_SSDF_CM_RED

# UTILITY
export TRANSPARENT=0x00000000

#!/usr/bin/env bash
# ──────────────────────────────────────────────────────────────────────────────
# Pierre Dark Theme for SketchyBar
# Based on pierrecomputer/theme
# Crisp blue accents on a near-black neutral base.
# ──────────────────────────────────────────────────────────────────────────────

# ACCENT COLORS (Pierre Dark palette)
export _SSDF_CM_ROSEWATER=0xfffafafa  # foreground
export _SSDF_CM_FLAMINGO=0xffa3a3a3   # secondary foreground
export _SSDF_CM_PINK=0xffe130ac       # magenta
export _SSDF_CM_MAUVE=0xff9d6afb      # purple
export _SSDF_CM_RED=0xffff2e3f        # danger
export _SSDF_CM_MAROON=0xffff678d     # keyword red
export _SSDF_CM_PEACH=0xffffa359      # orange
export _SSDF_CM_YELLOW=0xffffca00     # warning
export _SSDF_CM_GREEN=0xff07c480      # success
export _SSDF_CM_TEAL=0xff61d5c0       # teal
export _SSDF_CM_SKY=0xff08c0ef        # cyan
export _SSDF_CM_SAPPHIRE=0xff69b1ff   # decorator blue
export _SSDF_CM_BLUE=0xff009fff       # primary accent
export _SSDF_CM_LAVENDER=0xff9d6afb   # purple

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
export _SSDF_CM_SUBTEXT_1=0xfffafafa # Primary text
export _SSDF_CM_SUBTEXT_0=0xffa3a3a3 # Secondary text
export _SSDF_CM_OVERLAY_1=0xff737373 # Muted text
export _SSDF_CM_OVERLAY_0=0xff636363 # Disabled text
export _SSDF_CM_SURFACE_2=0xff636363 # Borders, separators
export _SSDF_CM_SURFACE_1=0xff1d1d1d # Selections, highlights
export _SSDF_CM_SURFACE_0=0xff171717 # Panels, sidebars

# BACKGROUND COLORS
export _SSDF_CM_MANTLE=0xdd0a0a0a         # Base with transparency
export _SSDF_CM_MANTLE_LIGHT=0xff0a0a0a   # Base
export _SSDF_CM_MANTLE_LIGHTER=0xff1d1d1d # Surface

# WORKSPACE DOT COLORS
export _SSDF_WS_BLUE=0xff009fff  # primary blue
export _SSDF_WS_CYAN=0xff08c0ef  # cyan
export _SSDF_WS_MAUVE=0xffe130ac # magenta
export _SSDF_WS_GREEN=0xff07c480 # green

# Legacy workspace aliases
export _SSDF_WS_TEAL=$_SSDF_WS_CYAN
export _SSDF_WS_PURPLE=$_SSDF_WS_MAUVE
export _SSDF_WS_MAGENTA=$_SSDF_WS_MAUVE
export _SSDF_WS_ORANGE=$_SSDF_CM_PEACH
export _SSDF_WS_ROSE=$_SSDF_CM_RED

# UTILITY
export TRANSPARENT=0x00000000

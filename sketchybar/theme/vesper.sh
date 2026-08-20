#!/usr/bin/env bash
# ──────────────────────────────────────────────────────────────────────────────
# Vesper Theme for SketchyBar
# Based on raunofreiberg/vesper
# Monochrome minimalism: gray icons, white for active/ok states, a single
# warm peach accent, and warm tones reserved for warnings and danger.
# ──────────────────────────────────────────────────────────────────────────────

# ACCENT COLORS (Vesper palette, flattened to the monochrome hierarchy)
export _SSDF_CM_ROSEWATER=0xffffffff  # foreground
export _SSDF_CM_FLAMINGO=0xffa0a0a0   # secondary foreground
export _SSDF_CM_PINK=0xffa0a0a0       # flattened to gray
export _SSDF_CM_MAUVE=0xffa0a0a0      # flattened to gray
export _SSDF_CM_RED=0xffff8080        # danger
export _SSDF_CM_MAROON=0xfff5a191     # soft red
export _SSDF_CM_PEACH=0xffffc799      # peach (primary accent)
export _SSDF_CM_YELLOW=0xffe6b99d     # warning
export _SSDF_CM_GREEN=0xffffffff      # ok/active states -> white
export _SSDF_CM_TEAL=0xffa0a0a0       # flattened to gray
export _SSDF_CM_SKY=0xffa0a0a0        # flattened to gray
export _SSDF_CM_SAPPHIRE=0xffa0a0a0   # flattened to gray
export _SSDF_CM_BLUE=0xffffc799       # primary accent
export _SSDF_CM_LAVENDER=0xffa0a0a0   # flattened to gray

# LEGACY ALIASES (backwards compatibility)
export _SSDF_CM_PURPLE=$_SSDF_CM_MAUVE
export _SSDF_CM_VIOLET=$_SSDF_CM_MAUVE
export _SSDF_CM_MAGENTA=$_SSDF_CM_PINK
export _SSDF_CM_CYAN=$_SSDF_CM_SKY
export _SSDF_CM_ORANGE=0xffa0a0a0     # cpu/wifi icons stay gray in vesper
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
export _SSDF_CM_SUBTEXT_1=0xffffffff # Primary text
export _SSDF_CM_SUBTEXT_0=0xffa0a0a0 # Secondary text
export _SSDF_CM_OVERLAY_1=0xff7e7e7e # Muted text
export _SSDF_CM_OVERLAY_0=0xff505050 # Disabled text
export _SSDF_CM_SURFACE_2=0xff505050 # Borders, separators
export _SSDF_CM_SURFACE_1=0xff232323 # Selections, highlights
export _SSDF_CM_SURFACE_0=0xff161616 # Panels, sidebars

# BACKGROUND COLORS
export _SSDF_CM_MANTLE=0xdd101010         # Base with transparency
export _SSDF_CM_MANTLE_LIGHT=0xff101010   # Base
export _SSDF_CM_MANTLE_LIGHTER=0xff232323 # Surface

# WORKSPACE DOT COLORS (monochrome ramp, peach reserved for the primary)
export _SSDF_WS_BLUE=0xffffc799  # peach (primary)
export _SSDF_WS_CYAN=0xffa0a0a0  # gray
export _SSDF_WS_MAUVE=0xff7e7e7e # dim gray
export _SSDF_WS_GREEN=0xffffffff # white

# Legacy workspace aliases
export _SSDF_WS_TEAL=$_SSDF_WS_CYAN
export _SSDF_WS_PURPLE=$_SSDF_WS_MAUVE
export _SSDF_WS_MAGENTA=$_SSDF_WS_MAUVE
export _SSDF_WS_ORANGE=$_SSDF_CM_PEACH
export _SSDF_WS_ROSE=$_SSDF_CM_RED

# UTILITY
export TRANSPARENT=0x00000000

#!/bin/sh

set -eu

xresources="${XDG_CONFIG_HOME:-$HOME/.config}/X11/Xresources"
scale=$(hyprctl -j monitors | jq -er '([.[] | select(.focused)][0] // .[0]).scale')
dpi=$(awk -v scale="$scale" 'BEGIN { printf "%.0f", 96 * scale }')

if [ -f "$xresources" ]; then
    xrdb -merge "$xresources"
fi
printf 'Xft.dpi: %s\n' "$dpi" | xrdb -merge

#!/usr/bin/env bash

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

selected=$(cliphist list | rofi \
    -dmenu \
    -i \
    -no-custom \
    -no-show-icons \
    -theme "$SCRIPT_DIR/theme.rasi")

[[ -n $selected ]] || exit 0
printf '%s\n' "$selected" | cliphist decode | wl-copy

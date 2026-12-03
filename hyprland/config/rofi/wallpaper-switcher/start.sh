#!/usr/bin/env bash

WALL_DIR="$HOME/Pictures/wallpapers"
ROFI_THEME="$HOME/.config/rofi/wallpaper-switcher/theme.rasi"

menu() {
    find -L "$WALL_DIR" -type f \
        \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.webp' \) \
        -printf '%P\n' | sort | while IFS= read -r rel; do
        printf '%s\0icon\x1f%s\n' "$rel" "$WALL_DIR/$rel"
    done
}

selected=$(menu | rofi \
    -dmenu \
    -i \
    -no-custom \
    -theme "$ROFI_THEME")

[[ -n $selected && -f "$WALL_DIR/$selected" ]] || exit 0
path="$WALL_DIR/$selected"

# Если демон не запущен, стартуем и ждём его готовности (до ~3 секунд)
if ! awww query >/dev/null 2>&1; then
    setsid awww-daemon >/dev/null 2>&1 &
    for _ in {1..15}; do
        awww query >/dev/null 2>&1 && break
        sleep 0.2
    done
fi

awww img "$path" --transition-type fade --transition-duration 1

matugen image "$path" --type scheme-neutral --source-color-index 0

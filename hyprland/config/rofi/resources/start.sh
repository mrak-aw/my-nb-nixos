#!/usr/bin/env bash

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

accent_color() {
    local c
    c=$(awk -F'[:;]' '/^[[:space:]]*accent:/{gsub(/[[:space:]]/, "", $2); print $2; exit}' "$SCRIPT_DIR/../colors.rasi" 2>/dev/null)
    printf '%s' "${c:-#85d2e8}"
}

cpu_temp() {
    local h name val
    for h in /sys/class/hwmon/hwmon*; do
        [[ -r $h/name && -r $h/temp1_input ]] || continue
        read -r name < "$h/name"
        case "$name" in
            coretemp|k10temp|zenpower|acpitz)
                read -r val < "$h/temp1_input"
                ((val > 0)) && { printf '%d°C' $((val / 1000)); return 0; }
                ;;
        esac
    done
}

cpu_freq() {
    awk '/cpu MHz/{s+=$4; n++} END{if (n) printf "%.2f GHz", s/n/1000}' /proc/cpuinfo
}

collect_lines() {
    local temp freq accent
    temp=$(cpu_temp)
    freq=$(cpu_freq)
    accent=$(accent_color)

    fastfetch -s "CPU:CPUUsage:GPU:Memory:Swap:Disk:LocalIp" -j 2>/dev/null | jq -r \
        --arg temp "$temp" --arg freq "$freq" --arg accent "$accent" '
        def esc: tostring | gsub("&"; "&amp;") | gsub("<"; "&lt;") | gsub(">"; "&gt;");
        def hl($s): "<span color=\"\($accent)\">\($s | esc)</span>";
        def fmt_pct($u; $t):
            if $t > 0 then (($u * 100 / $t) | round | tostring) + "%" else "0%" end;
        def pad2:
            if test("\\.[0-9]$") then . + "0"
            elif test("\\.") then .
            else . + ".00" end;
        def fmt_size:
            (if . >= 1073741824 then
                (((. / 1073741824) * 100 | round) / 100 | tostring | pad2) + " GiB"
            else
                (((. / 1048576) * 100 | round) / 100 | tostring | pad2) + " MiB"
            end);

        (map({(.type): .result}) | add) as $d |

        # CPU
        (($d.CPUUsage // []) | if length > 0 then (add / length | round | tostring) + "%" else "?" end) as $cpu_pct |
        (if $freq != "" then $freq
         elif ($d.CPU.frequency.max // 0) > 0 then ((($d.CPU.frequency.max / 1000) * 100 | round) / 100 | tostring | pad2) + " GHz"
         else "" end) as $cpu_freq |
        ([
            "\($d.CPU.cpu // "CPU" | esc)" + (if $cpu_freq != "" then " " + ($cpu_freq | esc) else "" end),
            (if $temp != "" then ($temp | esc) else empty end),
            "(\(hl($cpu_pct)))"
        ] | "\(hl("CPU:")) " + join(" - ")),

        # GPU
        (($d.GPU // [])[] |
            [
                (if .coreUsage != null then hl("\(.coreUsage | round)%") else empty end),
                (if .frequency != null then "\(.frequency) MHz" | esc else empty end),
                (if .temperature != null then "\(.temperature | round)°C" | esc else empty end)
            ] as $meta |
            "\(hl("GPU:")) \(.name // "GPU" | esc)" + (if ($meta | length) > 0 then " (" + ($meta | join(" · ")) + ")" else "" end)
        ),

        # Memory
        ($d.Memory | "\(hl("Memory:")) \(.used | fmt_size) / \(.total | fmt_size) (\(hl(fmt_pct(.used; .total))))"),

        # Swap
        (($d.Swap // [])[] | select(.total > 0) |
            "\(hl("Swap:")) \(.used | fmt_size) / \(.total | fmt_size) (\(hl(fmt_pct(.used; .total))))"
        ),

        # Disks (excluding btrfs subvolumes)
        (($d.Disk // [])[] | select(((.volumeType // []) | index("Subvolume")) | not) |
            ((.bytes.total // 0) - (.bytes.free // 0)) as $used |
            "\(hl("Disk " + .mountpoint + ":")) \($used | fmt_size) / \(.bytes.total | fmt_size) (\(hl(fmt_pct($used; .bytes.total)))) - \(.filesystem | esc)"
        ),

        # Local IP
        (($d.LocalIp // [])[] | select(.ipv4 != null) |
            "\(hl("Local IP (" + .name + "):")) \(.ipv4 | esc)"
        )
    '
}

main() {
    local choice
    while true; do
        choice=$({
            collect_lines
            printf '::refresh\0display\x1fОбновить\n'
        } | rofi \
            -dmenu \
            -i \
            -no-custom \
            -no-show-icons \
            -markup-rows \
            -format p \
            -me-select-entry "" \
            -me-accept-entry "MousePrimary" \
            -theme "$SCRIPT_DIR/theme.rasi") || return 0

        case "$choice" in
            "::refresh") continue ;;
            "")          return 0 ;;
            *)           printf '%s' "$choice" | wl-copy >/dev/null 2>&1; return 0 ;;
        esac
    done
}

main "$@"

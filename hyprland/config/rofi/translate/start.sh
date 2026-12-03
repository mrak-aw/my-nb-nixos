#!/usr/bin/env bash

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

rofi_menu() {
    rofi -dmenu -i -no-show-icons -me-select-entry "" -me-accept-entry "MousePrimary" "$@"
}

clip() {
    local out
    out=$(timeout 0.5 wl-paste "$@" --no-newline 2>/dev/null || true)
    out="${out#"${out%%[![:space:]]*}"}"
    printf '%s' "${out%"${out##*[![:space:]]}"}"
}

preview() {
    local s
    s=$(printf '%s' "$1" | tr '\n\r\t' '   ' | tr -s ' ')
    s="${s#"${s%%[![:space:]]*}"}"
    s="${s%"${s##*[![:space:]]}"}"
    ((${#s} > 52)) && printf '%s…' "${s:0:51}" || printf '%s' "$s"
}

pick_input() {
    local primary clip_txt chosen
    primary=$(clip --primary)
    clip_txt=$(clip)

    chosen=$({
        [[ -n $primary ]] && printf '::prim\0display\x1fВыделенный текст: %s\n' "$(preview "$primary")"
        [[ -n $clip_txt && $clip_txt != "$primary" ]] && printf '::clip\0display\x1fБуфер обмена: %s\n' "$(preview "$clip_txt")"
    } | rofi_menu -theme "$SCRIPT_DIR/input.rasi") || return 1

    [[ -n $chosen ]] || return 1
    case "$chosen" in
        "::prim") printf '%s' "$primary" ;;
        "::clip") printf '%s' "$clip_txt" ;;
        *)        printf '%s' "$chosen" ;;
    esac
}

translate_text() {
    local text="$1" target="$2" url out err=""
    for url in "https://clients5.google.com/translate_a/single" "https://translate.googleapis.com/translate_a/single"; do
        if out=$(curl -4 -sSfG --connect-timeout 4 --max-time 10 -A "Mozilla/5.0" \
            --data-urlencode "client=gtx" --data-urlencode "sl=auto" --data-urlencode "tl=$target" \
            --data-urlencode "dt=t" --data-urlencode "dt=bd" --data-urlencode "q=$text" "$url" 2>&1); then
            printf '%s' "$out"
            return 0
        fi
        err="$out"
    done
    printf '%s' "$err" >&2
    return 1
}

format_result() {
    printf '%s' "$1" | jq -j --arg src "$2" --arg tgt "${3^^}" '
        def esc: tostring | gsub("&"; "&amp;") | gsub("<"; "&lt;") | gsub(">"; "&gt;");
        def norm: gsub("[\\n\\r\\t]+"; " ") | gsub(" +"; " ") | sub("^ "; "") | sub(" $"; "");
        ([.[0][]?[0] // empty] | join("")) as $tr |
        ($src | norm | if length > 160 then .[0:159] + "…" else . end) as $s |
        ((.[1] // [])[:3] | map("\(.[0]): \((.[1] // [])[:5] | join(", "))")) as $vars |
        $tr, "\u0000",
        "<b>[\((.[2] // "auto") | ascii_upcase | esc) → \($tgt)]</b>  <i>\($s | esc)</i>\n\n<span size=\"large\" weight=\"bold\">\((if $tr == "" then "—" else $tr end) | esc)</span>",
        (if ($vars | length) > 0 then "\n\n" + ($vars | map("<small>\(esc)</small>") | join("\n")) else "" end),
        "\u0000"
    '
}

main() {
    local text="" target="" json translated mesg swap_target swap_label choice
    [[ ${1:-} == "--selection" ]] && text=$(clip --primary)

    while true; do
        if [[ -z $text ]]; then
            text=$(pick_input) || return 0
        fi
        [[ -n $text ]] || return 0

        if [[ -z $target ]]; then
            if [[ $text =~ ^([a-zA-Z]{2,3}(-[a-zA-Z]{2,4})?):[[:space:]]*([^/].*)$ ]]; then
                target="${BASH_REMATCH[1],,}"
                text="${BASH_REMATCH[3]}"
            elif [[ $text =~ [а-яА-ЯёЁ] ]]; then
                target="en"
            else
                target="ru"
            fi
        fi

        if ! json=$(translate_text "$text" "$target" 2>&1); then
            rofi -e "Ошибка перевода: $json"
            return 0
        fi

        {
            IFS= read -r -d '' translated
            IFS= read -r -d '' mesg
        } < <(format_result "$json" "$text" "$target")

        swap_target=$([[ $target == "ru" ]] && echo "en" || echo "ru")
        swap_label="Перевести на ${swap_target^^}"

        choice=$(printf '::copy\0display\x1fКопировать перевод\n::swap\0display\x1f%s\n::close\0display\x1fЗакрыть\n' "$swap_label" \
            | rofi_menu -markup -mesg "$mesg" -theme "$SCRIPT_DIR/result.rasi") || return 0

        case "$choice" in
            "::copy")       printf '%s' "$translated" | wl-copy >/dev/null 2>&1; return 0 ;;
            "::swap")       target="$swap_target" ;;
            "::close"|"")   return 0 ;;
            *)              text="$choice"; target="" ;;
        esac
    done
}

main "$@"

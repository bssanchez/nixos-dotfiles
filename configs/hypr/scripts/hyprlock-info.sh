#!/usr/bin/env bash

case "$1" in
date)
    kanji=(日 月 火 水 木 金 土)
    printf '%s   <span font_family="Noto Serif CJK JP" foreground="#a4161a">%s曜日</span>\n' \
        "$(date '+%A, %-d de %B')" "${kanji[$(date +%w)]}"
    ;;
midnight)
    # Jigoku Tsūshin only accepts requests at midnight.
    if [[ $(date +%H) == 00 ]]; then
        echo "地獄通信 · abierto"
    else
        left=$(($(date -d 'tomorrow 00:00' +%s) - $(date +%s)))
        printf '地獄通信 · abre en %dh %02dm\n' $((left / 3600)) $((left % 3600 / 60))
    fi
    ;;
battery)
    bat=/sys/class/power_supply/BAT0
    [[ -r $bat/capacity ]] || exit 0
    status=""
    [[ $(<"$bat/status") == Charging ]] && status=" · cargando"
    echo "電池 $(<"$bat/capacity")%$status"
    ;;
esac

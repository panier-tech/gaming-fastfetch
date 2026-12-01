#!/usr/bin/env bash

set -u

FASTFETCH="${FASTFETCH:-fastfetch}"

( 
  # カーソルの処理
  trap 'tput cnorm 2>/dev/null || true' EXIT
  trap 'exit 130' INT
  trap 'exit 143' TERM

  tput civis

  hue=0
  angle=0

  # 色相(HSV)から16進数カラーコード(#ff0000)に変換
  hsv_to_hex() {
    awk -v h="$1" 'BEGIN {
      h = h % 360
      c = 255
      x = int(c * (1 - ((h / 60) % 2 - 1 < 0 ? -((h / 60) % 2 - 1) : (h / 60) % 2 - 1)))

      if      (h < 60)  { r=c; g=x; b=0 }
      else if (h < 120) { r=x; g=c; b=0 }
      else if (h < 180) { r=0; g=c; b=x }
      else if (h < 240) { r=0; g=x; b=c }
      else if (h < 300) { r=x; g=0; b=c }
      else              { r=c; g=0; b=x }

      printf "#%02x%02x%02x", r, g, b
    }'
  }

  # メインループ
  while true; do
    for tilt in $(seq -80 2 80) $(seq 80 -2 -80); do
      angle=$(( (angle + 10) % 360 ))
      hue=$(( (hue + 32) % 360 ))

      c1=$(hsv_to_hex "$hue")
      c2=$(hsv_to_hex "$((hue + 60))")
      c3=$(hsv_to_hex "$((hue + 120))")

      printf '\033[H\033[2J'

      "$FASTFETCH" --structure none \
        --logo-type spin \
        --logo-spin-angle "$angle" \
        --logo-spin-tilt "$tilt" \
        --logo-color-1 "$c1" \
        --logo-color-2 "$c2" \
        --logo-color-3 "$c3" \
	"$@"

      sleep 0.03
    done
  done
)


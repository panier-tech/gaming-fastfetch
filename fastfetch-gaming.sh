#!/usr/bin/env bash

set -u

FASTFETCH="${FASTFETCH:-fastfetch}"

for arg in "$@"; do
  case "$arg" in
    -h|--help|-v|--version|--list-*)
      exec "$FASTFETCH" "$@"
      ;;
  esac
done

(
  trap 'printf "\033[?2026l\033[?25h\033[?1049l" 2>/dev/null || true' EXIT
  trap 'exit 130' INT
  trap 'exit 143' TERM

  printf '\033[?1049h\033[?25l'

  hue=0
  angle=0

  get_gaming_colors() {
    awk -v base_h="$1" '
    function hsv2hex(h,   c, x, r, g, b) {
      h = (h % 360 + 360) % 360
      c = 255
      x = int(c * (1 - ((h / 60) % 2 - 1 < 0 ? -((h / 60) % 2 - 1) : (h / 60) % 2 - 1)))
      if      (h < 60)  { r=c; g=x; b=0 }
      else if (h < 120) { r=x; g=c; b=0 }
      else if (h < 180) { r=0; g=c; b=x }
      else if (h < 240) { r=0; g=x; b=c }
      else if (h < 300) { r=x; g=0; b=c }
      else              { r=c; g=0; b=x }
      return sprintf("#%02x%02x%02x", r, g, b)
    }
    BEGIN {
      printf "%s %s %s %s %s",
        hsv2hex(base_h),
        hsv2hex(base_h + 72),
        hsv2hex(base_h + 144),
        hsv2hex(base_h + 216),
        hsv2hex(base_h + 288)
    }'
  }

  while true; do
    for tilt in $(seq -80 3 80) $(seq 80 -3 -80); do
      angle=$(( (angle + 12) % 360 ))
      hue=$(( (hue + 18) % 360 ))

      read -r c1 c2 c3 c_key c_title <<< "$(get_gaming_colors "$hue")"

      output="$("$FASTFETCH" \
	 --structure none \
        --pipe false \
        --logo-type spin \
        --logo-spin-angle "$angle" \
        --logo-spin-tilt "$tilt" \
        --logo-color-1 "$c1" \
        --logo-color-2 "$c2" \
        --logo-color-3 "$c3" \
        --color-keys "$c_key" \
        --color-title "$c_title" \
        --color-separator "$c1" \
        --percent-type 2 \
        "$@")"

      printf '\033[?2026h\033[H%s\033[K\033[J\033[?2026l' "${output//$'\n'/$'\033[K\n'}"

      sleep 0.025
    done
  done
)


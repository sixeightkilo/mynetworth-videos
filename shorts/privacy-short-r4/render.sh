#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.."

ffmpeg -v error -filter_complex_threads 2 \
  -i shorts/kling_20261208_VIDEO_A_realisti_4708_0.mp4 \
  -loop 1 -framerate 24 -i public/screenshots/dashboard-opening.png \
  -loop 1 -framerate 24 -i shorts/privacy-short-r1/sip-still.png \
  -i public/branding/logo.png \
  -i shorts/story-r3/phone-frame.png \
  -i shorts/privacy-short-r3/mynetworth-privacy-short-r3.mp4 \
  -filter_complex_script shorts/privacy-short-r4/privacy.ffgraph \
  -map '[v]' -map 5:a:0 -c:v libx264 -threads 4 -crf 17 -preset fast \
  -c:a copy -movflags +faststart -n \
  "${1:-shorts/privacy-short-r4/mynetworth-privacy-short-r4.mp4}"

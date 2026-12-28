#!/bin/bash
# Checks that a build starts, encodes, decodes and reaches HTTPS servers.
# Usage: test.sh <path to ffmpeg> <expected version>
set -euo pipefail

ffmpeg=$(cd "$(dirname "$1")" && pwd)/$(basename "$1")
cd "$(mktemp -d)"

"$ffmpeg" -version | tee version.txt
grep -F "ffmpeg version $2 " version.txt

run() { "$ffmpeg" -hide_banner -v error -xerror -y "$@"; }

video=(-f lavfi -i testsrc2=duration=1)
audio=(-f lavfi -i sine=duration=1)
run "${video[@]}" "${audio[@]}" -c:v libx264 -c:a aac h264.mp4
run "${video[@]}" "${audio[@]}" -c:v libvpx-vp9 -c:a libopus vp9.webm
run "${audio[@]}" -c:a libmp3lame audio.mp3
for file in h264.mp4 vp9.webm audio.mp3; do
  run -i "$file" -f null -
done

run -f data -i https://github.com/robots.txt -map 0 -c copy -f data page.txt
grep -i user-agent page.txt
echo "✅ This build works"

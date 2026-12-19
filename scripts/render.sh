#!/usr/bin/env bash
set -euo pipefail

DURATION_SECONDS="${DURATION_SECONDS:-60}"
WIDTH="${WIDTH:-1080}"
HEIGHT="${HEIGHT:-1920}"
FPS="${FPS:-30}"
OUTPUT="${OUTPUT:-out/render-test.mp4}"

mkdir -p "$(dirname "$OUTPUT")"

echo "Rendering ${DURATION_SECONDS}s at ${WIDTH}x${HEIGHT}, ${FPS} fps -> ${OUTPUT}"
echo "FFmpeg: $(ffmpeg -version | head -n 1)"
echo "CPU threads available: $(nproc 2>/dev/null || echo unknown)"

start_epoch="$(date +%s)"

ffmpeg -hide_banner -y \
  -f lavfi -i "testsrc2=size=${WIDTH}x${HEIGHT}:rate=${FPS}:duration=${DURATION_SECONDS}" \
  -f lavfi -i "sine=frequency=440:sample_rate=48000:duration=${DURATION_SECONDS}" \
  -filter_complex "[0:v]hue=h='t*20':s=1.15,format=yuv420p[v];[1:a]volume=0.05[a]" \
  -map "[v]" -map "[a]" \
  -c:v libx264 -preset medium -crf 21 -threads 0 \
  -c:a aac -b:a 128k \
  -movflags +faststart \
  -shortest \
  "$OUTPUT"

end_epoch="$(date +%s)"
echo "Render finished in $((end_epoch - start_epoch)) seconds"
ls -lh "$OUTPUT"
ffprobe -hide_banner -v error \
  -show_entries format=duration,size,bit_rate \
  -show_entries stream=codec_name,width,height,r_frame_rate \
  -of default=noprint_wrappers=1 \
  "$OUTPUT"
sha256sum "$OUTPUT"

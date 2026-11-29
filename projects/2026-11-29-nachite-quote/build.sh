#!/usr/bin/env bash
# nachite-quote: 0-credit cut from 5 Gemini stills + Gemini TTS (Achird), no music.
# Zooms are anchored at the BOTTOM-RIGHT corner so Gemini's sparkle mark (bottom-right, ~60-240 px in) is never cropped.
# Stills are pre-scaled 4x (4320x7680, exact 9:16, top trimmed) before zoompan, so the whole-pixel rounding is 1/4 px.
# Timing = voice (vo-raw.wav) delayed 0.3 s; cuts sit in the line pauses (silencedetect, 29 Nov).
set -euo pipefail
cd "$(dirname "$0")"
M=media; T=$M/out/tmp; mkdir -p "$T"
FPS=30

# shot  still  seconds  z_start  z_end
SHOTS="s1 s1 3.80 1.00 1.08
s2 s2 4.30 1.10 1.03
s3 s3 4.45 1.12 1.00
s4a s4a 2.90 1.00 1.08
s4b s4b 4.05 1.10 1.00
s5 s1 2.10 1.00 1.00"

list="$T/list.txt"; : > "$list"
while read -r name still dur z0 z1; do
  n=$(printf '%.0f' "$(echo "$dur*$FPS" | bc -l)")
  step=$(echo "($z1-$z0)/($n-1)" | bc -l)
  ffmpeg -hide_banner -loglevel error -y -loop 1 -framerate $FPS -t "$dur" -i "$M/stills/$still.png" -vf \
    "scale=4320:-2:flags=lanczos,crop=4320:7680:0:ih-7680,zoompan=z='$z0+($step)*on':x='iw-iw/zoom':y='ih-ih/zoom':d=1:s=1080x1920:fps=$FPS,format=yuv420p,setsar=1" \
    -frames:v "$n" -c:v libx264 -preset medium -crf 18 "$T/$name.mp4" </dev/null
  echo "file '$name.mp4'" >> "$list"
  echo "$name: $n frames"
done <<< "$SHOTS"

ffmpeg -hide_banner -loglevel error -y -f concat -safe 0 -i "$list" -c copy "$T/video.mp4"
ffmpeg -hide_banner -loglevel error -y -i "$T/video.mp4" -i "$M/audio/vo-raw.wav" -filter_complex \
  "[0:v]ass=captions.ass[v];[1:a]adelay=300:all=1,apad[a]" -map "[v]" -map "[a]" -shortest \
  -c:v libx264 -preset medium -crf 20 -c:a aac -b:a 160k -movflags +faststart "$M/out/nachite-v1.mp4"
ffprobe -v error -show_entries format=duration -of csv=p=0 "$M/out/nachite-v1.mp4"

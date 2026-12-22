#!/usr/bin/env bash
# Gajendra Moksham FULL video (Eps 1-3 as one vertical film, 1080x1920), 22 Dec 2026, 0 credits.
# Like Samudra Manthan's full video, but kept 9:16 (2:05, still a Short).
# Picture = the caption-free graded masters (ep*-gajendra-graded.mp4); sound = each episode's final mix.
# Ep 1 and Ep 2 are cut where their spoken teaser "తర్వాతి భాగంలో… X" begins, so their end cards go too;
# Ep 3 is whole (one end card, Sub line changed to "పూర్తి కథ"). Captions re-burned from captions-full.ass.
#   Ep 1 L9: voice ends 39.96 s, teaser starts 40.73 s -> cut 40.25 s (frame 966)
#   Ep 2 L9: voice ends 36.37 s, teaser starts 37.02 s -> cut 36.75 s (frame 882)
# Trim after setpts+fps (Samudra lesson: never by decoded-frame count before fps). 0.2 s audio fade into each cut.
# Run from the repo root, OUTSIDE 09:00-15:35 IST on market days:
#   nice -n 19 bash projects/2026-11-25-gajendra-moksham/build_full.sh
# Env: ONLY=video|copies|check runs one stage.
set -euo pipefail
cd "$(dirname "$0")"
O=media/out; FPS=24
EP=(1 2 3); CUT=(966 882 1145)          # frames kept at 24 fps (Ep 3 = all 1145)
OUT=$O/gajendra-full.mp4
h=$(date +%H%M); if [ "$h" -ge 0900 ] && [ "$h" -lt 1535 ] && [ "${FORCE:-0}" != 1 ]; then
  echo "09:00-15:35 IST: Kite bot hours, no encoding. (FORCE=1 to override)"; exit 1; fi
stage() { [ -z "${ONLY:-}" ] || [ "$ONLY" = "$1" ]; }

if stage video; then
  in=(); fc=""; cat=""
  for i in 0 1 2; do e=${EP[$i]}; n=${CUT[$i]}; d=$(printf '%.6f' "$(echo "$n/$FPS" | bc -l)")
    in+=(-i "$O/ep$e-gajendra-graded.mp4" -i "$O/ep$e-gajendra.mp4"); v=$((2*i)); a=$((2*i+1))
    fc+="[$v:v]setpts=PTS-STARTPTS,fps=$FPS,trim=end_frame=$n,setpts=PTS-STARTPTS,format=yuv420p[v$i];"
    if [ "$i" -lt 2 ]; then fo="afade=t=out:st=$(echo "$d-0.2"|bc -l):d=0.2"; else fo="anull"; fi
    fc+="[$a:a]aresample=48000,aformat=sample_fmts=fltp:channel_layouts=stereo,apad,atrim=0:$d,asetpts=N/SR/TB,$fo[a$i];"
    cat+="[v$i][a$i]"; done
  fc+="${cat}concat=n=3:v=1:a=1[vc][a];[vc]ass=captions-full.ass:shaping=complex,scale=out_range=tv,format=yuv420p[v]"
  ffmpeg -y -hide_banner -stats_period 30 "${in[@]}" -filter_complex "$fc" -map "[v]" -map "[a]" \
    -c:v libx264 -preset medium -crf 19 -pix_fmt yuv420p -color_range tv -colorspace bt709 -color_primaries bt709 -color_trc bt709 \
    -c:a aac -b:a 160k -ar 48000 -movflags +faststart "$OUT"
fi

if stage copies; then
  # phone preview (Telegram) and the <10 MB HEVC copy for the browser upload tool
  ffmpeg -y -v error -i "$OUT" -vf "scale=720:1280:flags=lanczos,format=yuv420p" -c:v libx264 -profile:v main -preset veryfast \
    -b:v 1.2M -maxrate 1.8M -bufsize 3M -color_range tv -c:a aac -b:a 128k -movflags +faststart "$O/gajendra-full-phone.mp4"
  P=$O/x265-2pass; X="-c:v libx265 -preset fast -b:v 500k -pix_fmt yuv420p"
  ffmpeg -y -v error -i "$OUT" $X -x265-params "pass=1:stats=$P.log:log-level=error" -an -f null /dev/null
  ffmpeg -y -v error -i "$OUT" $X -x265-params "pass=2:stats=$P.log:log-level=error" -tag:v hvc1 \
    -color_range tv -colorspace bt709 -color_primaries bt709 -color_trc bt709 -c:a aac -b:a 96k -movflags +faststart "$O/gajendra-full-yt.mp4"
  rm -f "$P"*; ls -l "$O"/gajendra-full*.mp4
fi

if stage check; then
  mkdir -p media/review-full
  ffmpeg -y -v error -i "$OUT" -vf "fps=1/5,scale=216:384,tile=9x3:padding=4" -frames:v 1 media/review-full/sheet.jpg
  for t in 39.9 40.4 76.4 77.1 123.5; do ffmpeg -y -v error -ss $t -i "$OUT" -frames:v 1 -vf scale=360:640 media/review-full/t$t.jpg; done
  for f in "$OUT" "$O/gajendra-full-yt.mp4"; do ffprobe -v error -show_entries stream=codec_name,width,height,pix_fmt,color_range:format=duration,size -of compact "$f" || true; done
  ffmpeg -nostats -hide_banner -i "$OUT" -af ebur128=peak=true -f null - 2>&1 | grep -E "^\s+(I|Peak):"
fi

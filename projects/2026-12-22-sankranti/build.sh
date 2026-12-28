#!/usr/bin/env bash
# Sankranti 2027 Short "కనుమ కథ" (28 Dec 2026). 9 narration lines -> 11 shots (5 Veo clips, 5 still zooms, end card).
# Each shot lasts as long as its narration line + GAP. Picture built at 720x1280, graded "rose" with GRADE_SCALE=1080:1920,
# then captions (captions.ass, written here from the wav lengths) and the mix (narration + clip ambience at 0.25, no music).
# Run from anywhere, OUTSIDE 09:00-15:35 IST on market days:  nice -n 19 bash projects/2026-12-22-sankranti/build.sh
# Env: ONLY=segs|grade|final|copies|check runs one stage.
set -euo pipefail
cd "$(dirname "$0")"
R=../..; M=media; T=$M/build; O=$M/out; mkdir -p "$T" "$O"
FPS=24; GAP=0.30; LEAD=0.15; END=3.0
h=$(date +%H%M); if [ "$h" -ge 0900 ] && [ "$h" -lt 1535 ] && [ "${FORCE:-0}" != 1 ]; then
  echo "09:00-15:35 IST: Kite bot hours, no encoding. (FORCE=1 to override)"; exit 1; fi
stage() { [ -z "${ONLY:-}" ] || [ "$ONLY" = "$1" ]; }
dur() { ffprobe -v error -show_entries format=duration -of csv=p=0 "$1"; }
calc() { awk "BEGIN{printf \"%.3f\", $1}"; }

# shot list: line  shot  kind(V/Z)  share-of-line  zoom(in/out/pan)
SHOTS=(
"1 K-01 V 1.00 -"
"2 K-02 Z 0.40 in"
"2 K-03 V 0.60 -"
"3 K-04 Z 1.00 in"
"4 K-05 V 1.00 -"
"5 K-06 Z 1.00 out"
"6 K-07 Z 1.00 in"
"7 K-08 V 1.00 -"
"8 K-09 V 1.00 -"
"9 K-10 Z 1.00 out"
)

# line lengths (narration wav + GAP; line 1 also gets LEAD)
declare -A LD
for i in $(seq 1 9); do d=$(dur $M/audio/n0$i.wav); LD[$i]=$(calc "$d+$GAP"); done
LD[1]=$(calc "${LD[1]}+$LEAD")

if stage segs; then
  : > $T/list.txt; n=0
  for s in "${SHOTS[@]}"; do read -r ln shot kind share zm <<<"$s"; n=$((n+1))
    d=$(calc "${LD[$ln]}*$share"); f=$T/seg$(printf %02d $n).mkv; nf=$(awk "BEGIN{printf \"%d\", $d*$FPS+0.5}")
    if [ "$kind" = V ]; then
      cd_=$(dur $M/clips/$shot.mp4); sp=1; [ "$(awk "BEGIN{print ($d>$cd_-0.1)}")" = 1 ] && sp=$(calc "$d/($cd_-0.1)")
      ffmpeg -y -v error -i $M/clips/$shot.mp4 -filter_complex \
        "[0:v]setpts=$sp*(PTS-STARTPTS),fps=$FPS,trim=end_frame=$nf,setpts=PTS-STARTPTS,scale=720:1280,setsar=1,format=yuv420p[v];\
[0:a]aresample=48000,aformat=sample_fmts=fltp:channel_layouts=stereo,volume=0.25,apad,atrim=0:$d,asetpts=N/SR/TB,afade=t=in:d=0.15,afade=t=out:st=$(calc "$d-0.25"):d=0.25[a]" \
        -map "[v]" -map "[a]" -c:v libx264 -preset ultrafast -crf 14 -c:a pcm_s16le $f
    else
      case $zm in in) z="1+0.10*on/$nf"; x="iw/2-(iw/zoom/2)"; y="ih/2-(ih/zoom/2)";;
                  out) z="1.10-0.10*on/$nf"; x="iw/2-(iw/zoom/2)"; y="ih/2-(ih/zoom/2)";; esac
      ffmpeg -y -v error -loop 1 -i $M/stills/s${shot}_a.jpg -f lavfi -i anullsrc=r=48000:cl=stereo -filter_complex \
        "[0:v]scale=1440:2560:force_original_aspect_ratio=increase,crop=1440:2560,zoompan=z='$z':x='$x':y='$y':d=$nf:s=720x1280:fps=$FPS,trim=end_frame=$nf,setsar=1,format=yuv420p[v];[1:a]atrim=0:$d[a]" \
        -map "[v]" -map "[a]" -t $d -c:v libx264 -preset ultrafast -crf 14 -c:a pcm_s16le $f
    fi
    echo "file '$(basename $f)'" >> $T/list.txt; echo "seg $n $shot $kind ${d}s"
  done
  # end card: K-10 still, blurred and darkened, slow zoom; text comes from captions.ass
  nf=$(awk "BEGIN{printf \"%d\", $END*$FPS}")
  ffmpeg -y -v error -loop 1 -i $M/stills/sK-10_a.jpg -f lavfi -i anullsrc=r=48000:cl=stereo -filter_complex \
    "[0:v]scale=1440:2560:force_original_aspect_ratio=increase,crop=1440:2560,zoompan=z='1.10+0.04*on/$nf':x='iw/2-(iw/zoom/2)':y='ih/2-(ih/zoom/2)':d=$nf:s=720x1280:fps=$FPS,gblur=sigma=14,eq=brightness=-0.18,trim=end_frame=$nf,setsar=1,format=yuv420p[v];[1:a]atrim=0:$END[a]" \
    -map "[v]" -map "[a]" -t $END -c:v libx264 -preset ultrafast -crf 14 -c:a pcm_s16le $T/seg11.mkv
  echo "file 'seg11.mkv'" >> $T/list.txt
  ffmpeg -y -v error -f concat -safe 0 -i $T/list.txt -c copy $T/rough.mkv
  echo "rough: $(dur $T/rough.mkv) s"
fi

if stage grade; then
  ffmpeg -y -v error -i $T/rough.mkv -map 0:v -c copy $T/rough-v.mkv
  GRADE_SCALE=1080:1920 bash $R/scripts/grade.sh $T/rough-v.mkv $T/graded.mp4 1.0 rose
fi

if stage final; then
  # captions from the real line lengths
  python3 - "$LEAD" "$GAP" "$END" $(for k in $(seq 1 9); do echo "${LD[$k]}"; done) <<'PY' > captions.ass
import sys
lead, gap, end = map(float, sys.argv[1:4]); ld = [float(x) for x in sys.argv[4:13]]
lines = [l.strip() for l in open('narration.txt', encoding='utf-8') if l.strip() and not l.startswith('#')]
def ts(t): h=int(t//3600); m=int(t%3600//60); s=t%60; return f"{h}:{m:02d}:{s:05.2f}"
print("""[Script Info]
ScriptType: v4.00+
PlayResX: 1080
PlayResY: 1920
WrapStyle: 0

[V4+ Styles]
Format: Name, Fontname, Fontsize, PrimaryColour, SecondaryColour, OutlineColour, BackColour, Bold, Italic, Underline, StrikeOut, ScaleX, ScaleY, Spacing, Angle, BorderStyle, Outline, Shadow, Alignment, MarginL, MarginR, MarginV, Encoding
Style: Cap,Noto Serif Telugu,62,&H00FFFFFF,&H00FFFFFF,&H00101010,&H99000000,-1,0,0,0,100,100,0,0,1,4,3,2,70,70,440,1
Style: Title,Noto Serif Telugu,130,&H006AC8F5,&H006AC8F5,&H00101010,&H99000000,-1,0,0,0,100,100,0,0,1,5,6,5,0,0,0,1
Style: Sub,Noto Serif Telugu,78,&H00E8F0F5,&H00E8F0F5,&H00101010,&H99000000,-1,0,0,0,100,100,0,0,1,3,4,5,0,0,0,1
Style: Brand,Noto Serif Telugu,40,&H00C8E6F3,&H00C8E6F3,&H00101010,&H99000000,-1,0,0,0,100,100,0,0,1,3,4,5,0,0,0,1

[Events]
Format: Layer, Start, End, Style, Name, MarginL, MarginR, MarginV, Effect, Text""")
t = 0.0
for i, (txt, d) in enumerate(zip(lines, ld)):
    st = t + (lead if i == 0 else 0); t += d
    print(f"Dialogue: 0,{ts(st)},{ts(t)},Cap,,0,0,0,,{txt}")
e = t + end
print(f"Dialogue: 0,{ts(t+0.1)},{ts(e)},Title,,0,0,0,,{{\\pos(540,860)\\fad(400,0)}}కనుమ కథ")
print(f"Dialogue: 0,{ts(t+0.1)},{ts(e)},Brand,,0,0,0,,{{\\pos(540,1010)\\fs56\\fad(400,0)}}UmaAI Studio")
print(f"Dialogue: 0,{ts(t+0.3)},{ts(e)},Sub,,0,0,0,,{{\\pos(540,1180)\\fs54\\fad(400,0)}}సబ్‌స్క్రైబ్ చేయండి · మరిన్ని కథలు వస్తున్నాయి")
PY
  # narration track: each line placed at its start time
  in=(); fc=""; mx=""; t=0; i=0
  for k in $(seq 1 9); do st=$t; [ $k = 1 ] && st=$LEAD
    in+=(-i $M/audio/n0$k.wav); ms=$(awk "BEGIN{printf \"%d\", $st*1000}")
    fc+="[$i:a]aresample=48000,aformat=channel_layouts=stereo,adelay=${ms}|${ms}[n$k];"; mx+="[n$k]"
    t=$(calc "$t+${LD[$k]}"); i=$((i+1)); done
  in+=(-i $T/rough.mkv -i $T/graded.mp4)
  fc+="${mx}amix=inputs=9:normalize=0[nar];[$i:a]aresample=48000[amb];[nar][amb]amix=inputs=2:normalize=0,loudnorm=I=-14:TP=-1.5,aresample=48000[a];"
  fc+="[$((i+1)):v]ass=captions.ass:shaping=complex,scale=out_range=tv,format=yuv420p[v]"
  ffmpeg -y -hide_banner -v error "${in[@]}" -filter_complex "$fc" -map "[v]" -map "[a]" -shortest \
    -c:v libx264 -preset medium -crf 19 -pix_fmt yuv420p -color_range tv -colorspace bt709 -color_primaries bt709 -color_trc bt709 \
    -c:a aac -b:a 160k -ar 48000 -movflags +faststart $O/kanuma.mp4
  echo "final: $(dur $O/kanuma.mp4) s"
fi

if stage copies; then
  ffmpeg -y -v error -i $O/kanuma.mp4 -vf "scale=720:1280:flags=lanczos,format=yuv420p" -c:v libx264 -profile:v main -preset veryfast \
    -b:v 1.2M -maxrate 1.8M -bufsize 3M -color_range tv -c:a aac -b:a 128k -movflags +faststart $O/kanuma-phone.mp4
  ls -l $O/kanuma*.mp4
fi

if stage check; then
  mkdir -p $M/review-final
  ffmpeg -y -v error -i $O/kanuma.mp4 -vf "fps=1/3,scale=180:320,tile=8x2:padding=4" -frames:v 1 $M/review-final/sheet.jpg
  ffprobe -v error -show_entries stream=codec_name,width,height,pix_fmt:format=duration,size -of compact $O/kanuma.mp4
  ffmpeg -nostats -hide_banner -i $O/kanuma.mp4 -af ebur128=peak=true -f null - 2>&1 | grep -E "^\s+(I|Peak):"
fi

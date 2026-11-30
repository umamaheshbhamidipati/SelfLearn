# Log — nachite-quote

## Generation

| Date | Shot | Mode | Credits | Result | What I changed |
|---|---|---|---|---|---|
| 2026-11-29 | char_sheet | Gemini app (Nano Banana), free | 0 | PASS, 1 try | hero ~26 + heroine ~24, painted Indian anime |
| 2026-11-29 | s1 | Gemini, same chat as sheet | 0 | PASS, 1 try | eyes open (brief said closed) |
| 2026-11-29 | s2 | Gemini | 0 | PASS, 1 try | hero small in the street, heroine at the shutter |
| 2026-11-29 | s3 | Gemini | 0 | PASS, 1 try | back view on the rock |
| 2026-11-29 | s4a | Gemini | 0 | PASS, 1 try | both walking, pink sunset |
| 2026-11-29 | s4b | Gemini | 0 | PASS, 1 try | top-down terrace + dog; he half-smiles (brief said sad) |

**Credits used total:** 0 (stills only, Gemini app free)

## After 7 days (Instagram Insights / YouTube Studio)

| Metric | Instagram | YouTube Shorts |
|---|---|---|
| Views | | |
| **Average watch time** (main metric; baseline 0:02) | | |
| % views from non-followers | | |
| **Shares** | | |
| **Saves** | | |
| Follows / subscribers gained | | |
| Likes / comments | | |

One lesson (also add to `docs/lessons.md`):

## 2026-11-29
- Owner sent 8 mood refs + the quote. Project created; brief, shots and script written (0 credits planned).
- Next: owner OKs the plan + series name; then stills in Gemini (free), voice, cut. Build in a fresh session.

## 2026-11-29 (stills)
- Made 6 stills in the Gemini app (Nano Banana), owner's UmaSocial Chrome, 0 credits: `media/stills/char_sheet.png`,
  `s1`, `s2`, `s3`, `s4a`, `s4b` (1536x2752; sheet 2752x1536). All scenes generated in the same chat as the
  character sheet so the faces carry over. Refs were not uploaded; scenes written from the shot list only.
- Pre-flight: all PASS (same hero 1/3/4a/4b, same heroine 2/4a, young adults, only Gemini's sparkle mark, own
  compositions). No re-rolls. Minor: s1 eyes open, s4b half-smile.
- Contact sheet sent to Telegram: "OK stills / redo which?". Waiting on owner.
- Gotcha: Chrome stopped saving Gemini downloads after ~4 in a row (Gemini still said "Image downloaded"); reloading
  the chat page fixed it. Downloads keep the server's old mtime, so pick new files by ctime against a marker file,
  never `ls -t` (two stray older Gemini files in ~/Downloads were picked by mistake, then put back).
- Owner OK on the stills ("Ok", 29 Nov).

## 2026-11-29 (v1 cut)
- **Voice:** `narration.txt` (the 5 lines word for word) → `scripts/tts.sh` Achird, 1 TTS request, no style prefix →
  `media/audio/vo-raw.wav` 20.4 s. Gemini transcription: lines 1-4 present, no non-Telugu speech (it skipped the short last
  line; silencedetect shows a separate ~1 s segment at 19.4 s). Line starts: 0, 3.6, 7.9, 12.4 (4b at 15.26), 19.4 s.
  Not checked by ear.
- **Music:** none. No soft-piano track on the laptop (only the devotional Hanu Dixit / Raag Hamsadhwani tracks); noted in `publish.md`.
- **Cut:** `build.sh` + `captions.ass` → `media/out/nachite-v1.mp4`, 21.6 s, 1080x1920, 30 fps, -16.3 LUFS, 8.3 MB.
  Shots timed to the voice (s1 3.8 / s2 4.3 / s3 4.45 / s4a 2.9 / s4b 4.05 / loop 2.1 s), hard cuts in the pauses.
  Stills pre-scaled 4x before zoompan. Zooms anchored bottom-right so Gemini's sparkle stays in every frame
  (so s2 is a slow pull-out, not a pan toward her). Captions Noto Sans Telugu, "సేకరణ" in the last 2 s; the last shot is
  s1's first frame (first vs last frame diff 0.8/255). No branding. Render 5.5 min on the laptop.
- Preview sent to Telegram (video): "OK, or what to change (voice / music / timing)?". Waiting on owner. 0 credits.

- Owner OK on v1 ("Ok", 30 Nov). Final: `media/out/nachite-v1.mp4`. No posting planned (owner).

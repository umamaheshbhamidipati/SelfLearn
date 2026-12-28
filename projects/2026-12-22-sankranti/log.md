# Log — sankranti

## Generation

| Date | Shot | Mode | Credits | Result | What I changed |
|---|---|---|---|---|---|

**Credits used total:** 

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

## 2026-12-22
- Date checked: Sankranti Fri 15 Jan 2027 (Bhogi 14, Kanuma 16), Drik Panchang + Prokerala. See brief.md.
- brief.md: 3 options (A Nandi/Kanuma recommended, B Surya-Shani, C Goda Kalyanam). Sent to the owner by Telegram 10:45 IST.
- Credits: 0 spent. Spending PAUSED until the owner approves an exact shot list + cap.
- Next: owner picks A/B/C → script.md, shots.md, docs/weekly/2026-12-2x.md → owner approves → stills (0 credits) → clips.
- 22 Dec: owner picked **A** ("Go with the Kanuma cattle story", in the main session, relayed). Wrote script.md, narration.txt, shots.md, docs/weekly/2026-12-22.md (Flow cap 80). Stills (0 credits) allowed now; clips wait for approval of the exact list + cap.
- 22 Dec 10:50–11:10: stills in Flow project "Dec 22 - 10:50" (flow.google.com/project/06261cdf-3f4c-42f1-bfbf-be4a67c20cf8),
  Nano Banana 2.1, 9:16, x1, **0 credits**. Flow balance read first: **250 credits, "Resets Jan 15"**.
  Refs: `media/refs/nandi_A.jpg` (first try came out a black yak-like bull: rejected; "SNOW-WHITE … not black, not a yak" fixed it),
  `media/refs/bull_A.jpg`, Shiva = tripurasura `shiva_A.jpg` (uploaded into the project). Stills sK-01…sK-10 `_a`, all color_check OK.
  My check: all 10 PASS (K-02 Shiva small in frame, face a little soft; fine for a 3 s zoom). Sheet `media/out/stills-sheet.jpg` sent to the owner.
  Flow UI note: typing while no field has focus fires shortcuts (opened crop, switched on Flow Agent): click the prompt box and check
  `document.activeElement` before typing; turn Flow Agent off (it can spend credits).

## 28 Dec: approved
- Owner approved the 11-shot list + 80-credit Flow cap ("Yes, both", main session, relayed by AI Video). Recorded in docs/weekly/2026-12-22.md.
- 18:50 Flow balance read: 250 (Resets Jan 15). Flow Agent was ON again on page load: turned off before anything else.
  Mode: Video > Frames, Veo 3.1 Lite, 9:16, x1, 720p 8 s, 10 credits each.
- First tries sent, one click each: K-01, K-03, K-05, K-08, K-09 = 50 credits (cap 80; 30 reserve left).
  Picking a start frame: open Start, then click the asset row by its name with JS (`[aria-label="Asset list"] [role=option]`), then "Add to prompt".
- 18:57 all 5 clips downloaded to media/clips/K-0{1,3,5,8,9}.mp4 (720x1280, 8 s, with audio). Flow tile "Download" button works
  (slow, ~5 s each; a first click looked like it did nothing).
- Review (subagent, 8-frame strips): K-01 PASS, K-05 PASS, K-09 PASS. K-03: bull floats toward camera while the camera sinks to
  the village; it doesn't travel down the beam, but it reads as "coming to earth": accepted. K-08: no new furrow forms, but it reads as
  ploughing: accepted. No retries: **spent 50 of 80; balance should be 200.** Reserve 30 unused.
- TTS: Gemini free tier gave 503/429 on the first run; lines 2,3,4,6 done; retrying 1,5,7,8,9 35 s apart.
- 19:30 Flow balance after: **200** (Resets Jan 15 3:47 PM). Spent 50 of the 80 cap; Higgsfield 0.
- TTS done (retries 35 s apart worked): 9 lines, 41.9 s of speech, Achird.
- build.sh (19:01-19:17, 16 min, nice 19): media/out/kanuma.mp4 47.8 s 1080x1920, -14.1 LUFS, peak -1.5; kanuma-phone.mp4 7.5 MB.
  color_check OK (R/B 1.07). vision_check.sh exited 1 with no message (Gemini quota, probably): skipped; frame review by subagent instead.
- Draft post text added to publish.md (NOT approved).
- Pre-flight (subagent + my spot check): first try FAIL, captions out of sync (build.sh passed an associative array with "${LD[@]}",
  so the order was wrong). Fixed (explicit LD[1..9]); re-rendered final/copies/check at 19:28. Caption ends now 5.06 … 44.79 = line ends.
  Re-check: **PASS**: bull face on frame 1; Telugu captions correct and in sync; no black frames; anatomy OK; young adults only;
  end card readable; colours OK (R/B 1.07); Veo watermark visible, not cropped. Notes: Shiva's cobra glows neon-blue; white rangoli
  dots in K-09 look a little like lettering. Not checked by ear (no speakers here): owner to listen.
- Sent kanuma-phone.mp4 + publish.md draft text to the owner for word-for-word approval. YouTube is scheduled only after that.
- 19:35 Owner approved: "Kanuma video approved, schedule Tue 12 Jan 6pm" (relayed by AI Video). publish.md unchanged since 9c5b23a (git diff empty). Scheduling YouTube.

## 28 Dec ~20:00-20:12: SCHEDULED on YouTube
- UmaAI Studio: **https://youtube.com/shorts/hdugY3gu7AU**, public **Tue 12 Jan 2027 6:00 PM** (browser TZ Asia/Calcutta; Studio edit
  page read back: Jan 12, 2027 / 6:00PM, "private before publishing"), visibility Scheduled.
- Upload file `media/out/kanuma-yt.mp4` (HEVC 1.3 Mbps 2-pass + AAC 128k, 8.5 MB, 47.8 s). The first 500k copy (3.5 MB) was too soft:
  re-encoded (~10 min each encode on this laptop).
- Title/description set via JS (execCommand insertText) and read back on the edit page: title exact; description 856 UTF-16 units =
  852 code points + 4 emoji surrogates, identical to the approved text. AI use = Yes; not made for kids; no age restriction;
  playlist Devotional Stories. Checks: "Checks complete" before scheduling.
- Gotcha: typing "#" in the description opens a hashtag suggestion list over the dialog: click the "Details" heading to close it (not Escape).
- NEXT (12 Jan after 18:00): confirm public, then `scripts/metrics.py post` (slug `kanuma`, youtube, 2027-01-12). Instagram +
  Facebook: the owner posts by hand with the approved caption; register those links when the owner sends them.

# Shots: Sankranti 2027 "కనుమ కథ: నంది పొరపాటు" (DRAFT 22 Dec, waiting for the owner's OK: `docs/weekly/2026-12-22.md`)

Cap proposed: **Flow Veo 3.1 Lite 720p 80 credits** (one Approve per clip, never "Always approve", no 1080p, stop at 80),
Higgsfield 0, stills 0. Anything not in this table needs a new owner OK.
Rules: `docs/preflight-checklist.md`; NO deity names in Flow motion prompts (prominent-people filter, 16 Nov: say "the
man with the crescent moon in his hair", "the white bull"); no hands holding or passing objects in V shots (lesson 10-11 Nov);
every motion prompt ends with a "Sound:" line + "No music, no speech."
Media: `media/{refs,stills,clips,clips/old,audio,out}`. Stills named `s<shot>_<letter>.jpg` (e.g. `sK-01_a.jpg`).

## Locked refs
- Shiva = `projects/2026-11-18-tripurasura/media/refs/shiva_A.jpg` (`docs/characters.md`): attach to every Shiva still; 2-up check.
- **New:** `media/refs/nandi_A.jpg` (divine Nandi) and `media/refs/bull_A.jpg` (the village bull in K-01/K-08/K-09).
  Made first; owner OKs them on the stills contact sheet; then add to `docs/characters.md`.

## Blocks (copy word for word)

**Colour line (every still):** "Ultra-detailed cinematic still, NEUTRAL natural colour balance, true-to-life
colours, no orange or pink cast, cool neutral light with a thin warm rim light, razor-sharp focus, shallow depth of
field. Vertical 9:16, full frame edge to edge, no black bars, no text, no logos, no watermark."

**NANDI (divine):** "a majestic pure-white Ongole-type bull with a large rounded hump, short curved horns, a soft
dewlap and calm dark eyes; otherworldly celestial ornaments, not human-made: horn caps and a neck band of glowing
light and translucent crystal, small pieces floating weightlessly, a faint golden glow around him; real bull anatomy:
one head, two horns, two ears, one hump, four legs, one tail; no rider, no saddle."

**VILLAGE BULL (Kanuma decor):** "a strong white Ongole-type bull with a large hump, horns painted in bright bands of
red, yellow and green with small brass caps, a fresh marigold and jasmine garland, a string of small brass bells on a
red cord, a colourful embroidered cloth over the back; real bull anatomy: one head, two horns, one hump, four legs, one tail."

**SHIVA (with shiva_A.jpg):** "a divinely handsome young god (about 25), flawless crisp luminous skin with a soft
blue-grey tint, a blue throat, matted hair piled high with a glowing crescent moon and a thin stream of water, a calm
third eye, a gentle cobra around his neck, tiger-skin cloth, otherworldly celestial ornaments of glowing light."

**VILLAGERS:** "young Telugu villagers in their twenties, natural healthy brown skin, men in white dhotis and cotton
shirts or towels on the shoulder, women in cotton half-sarees and sarees, normal Telugu silver and gold jewellery."
Never: old, elderly, grandmother, children.

**SET A, Kailasa:** "a snowy Himalayan peak above the clouds at dawn, a flat rock ledge, soft mist."
**SET B, village:** "a green Andhra village at sunrise: thatched and tiled houses, a dusty lane, paddy and sugarcane
fields, palm trees, coloured rangoli muggulu on swept courtyards."

**Narration:** `narration.txt` (9 lines). Time it with `scripts/tts.sh` BEFORE generating clips; shots must add up to it.

| # | ~s | Line | What happens | Type | Budget | Fallback | Status |
|---|---|---|---|---|---|---|---|
| K-01 | 4 | 1 | HOOK: village bull (Kanuma decor) face close-up in a courtyard at sunrise, turns its head to camera, bells sway | V | 10 (+10 reserve) | Z on the still | todo |
| K-02 | 3 | 2 | Kailasa: Shiva seated on the ledge, Nandi standing before him, Shiva's hand raised in instruction | Z | 0 | | todo |
| K-03 | 3 | 2 | Nandi descends on a soft beam of golden light through the clouds toward the green village | V | 10 | Z top-down still | todo |
| K-04 | 5 | 3 | Shiva medium close-up, calm, speaking to Nandi (Nandi's head in the foreground, out of focus) | Z | 0 | | todo |
| K-05 | 5 | 4 | Village square: Nandi before a crowd of young villagers; they turn to each other, cheer, raise arms (the mix-up) | V | 10 | Z on the still | todo |
| K-06 | 4 | 5 | Young farmers resting, tired, beside near-empty grain baskets at the edge of a dry, unploughed field | Z | 0 | | todo |
| K-07 | 5 | 6 | Kailasa: Shiva, gentle smile, hand raised in blessing; Nandi bows his head | Z | 0 | | todo |
| K-08 | 5 | 7 | Sunrise field: the white bull pulls a wooden plough, a young farmer walks behind it, wide side view | V | 10 (+10 reserve) | Z on the still | todo |
| K-09 | 5 | 8 | Kanuma today: decorated cattle walk down the village lane past muggulu; young villagers clap in the background | V | 10 (+10 reserve) | Z on the still | todo |
| K-10 | 3 | 9 | Wide festive courtyard: big muggulu with gobbemmalu, the decorated bull, a young family in festive clothes, kites in the sky | Z | 0 | | todo |
| K-11 | 3 | (card) | End card: కనుమ కథ / UmaAI Studio / సబ్‌స్క్రైబ్ చేయండి · మరిన్ని కథలు వస్తున్నాయి | Z | 0 | | todo |
| | ~45 | | | **5 V** | **50 + 30 reserve = 80** | | |

Reserve 30 = one re-roll each for K-01 (hook), K-08 (plough: object + animal, most likely to fail), K-09 (several animals).
If a V shot fails twice, use its free zoom; never spend past 80.

## Must be true (with `docs/preflight-checklist.md`; check each YES/NO before showing the owner)
- All: colour/look line holds (`color_check.sh` OK); every person a young adult; no text/logos except the end card; bull
  anatomy right in every frame (one head, two horns, one hump, four legs, one tail; count legs on walking frames).
- K-01: first frame already the bull's face (no slow reveal); painted horns + garland + bells visible; bells move; no person riding.
- K-02/K-04/K-07: Shiva matches shiva_A (2-up check): blue throat, crescent moon, third eye, cobra; flawless young face;
  exactly two arms; Nandi is the same white bull as nandi_A, standing on rock, not floating; eyes open, looking at Nandi (K-04) or the viewer (K-07).
- K-03: Nandi upright, legs under him, moving down along the beam (not sliding sideways, not morphing); the village visible below.
- K-05: Nandi in the square on the ground; villagers' faces cheerful, no one touching Nandi; no extra limbs in the crowd.
- K-06: tired but not starving or ill-looking; baskets nearly empty; no children.
- K-08: plough is attached by a yoke to the bull's neck and moves WITH the bull; farmer walks behind, hands on the plough
  handle (no floating plough, no second bull appearing); furrow forms behind.
- K-09: every animal has four legs while walking; decorations stay on; nobody under the hooves; no blood, no fireworks.
- K-10: muggulu are real chalk-powder patterns on the ground; kites are small and in the sky; no text in the rangoli.
- K-11: Telugu shaped correctly (ASS + shaping=complex, letter spacing 0); AI watermark not covered.
- Line→picture: line 3 = Shiva speaking; line 4 = Nandi announcing to villagers; line 6 = Shiva giving Nandi the task; line 8 = decorated cattle.

## Prompts
Stills prompts: written in `stills-prompts.md` when the stills are made. Motion prompts: `motion-prompts.md`, written after
the stills pass, one per V shot, motion only, ending with "Sound: …  No music, no speech."

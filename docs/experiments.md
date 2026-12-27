# Experiment register

Rule: each video tests ONE main variable, with the success metric written BEFORE posting. Verdict only from
`docs/metrics.csv` at 7 days. With a few hundred views per video most verdicts will be **inconclusive**: say so.
Changes to skills/prompts/scripts go in a git commit that names the experiment; rollback = `git revert`.
Owner approves every merge, publish and spend.

| ID | Video | Variable changed (vs previous) | Hypothesis | Success metric (set before posting) | Status | Verdict |
|---|---|---|---|---|---|---|
| E1 | Karthika Deepam | Save/share call-to-action in the caption | A "save / share with family" line produces the first saves (baseline 0 saves on both Diwali posts) | Saves > 0 on Instagram at 7 days | planned (post Mon 16 Nov) | **Inconclusive (not measured)**, 29 Nov: no Instagram Karthika post is registered in `docs/posts.csv`, so no 7-day Instagram reading exists |
| E2 | Karthika Deepam | AI narrator (Achird) instead of the owner's voice | Full narration holds viewers longer than the Diwali reels' short voice-over | Instagram avg watch > 4 s (Lakshmi reel) | planned | **Inconclusive (not measured)**, 29 Nov: same reason as E1. (YouTube, not the pre-set metric: 0:14 avg, 68% viewed at 5d, 21 Nov) |

| E6 | Tripurasura Ep 3 (Tue 24 Nov) | A follow ask: end-card line + caption line + pinned comment (one bundled variable; Ep 1 and Ep 2 of the same series have none) | Viewers who finish a series don't know there is more; asking turns a few of them into followers (21 Nov: 99%+ of IG views are non-followers, Tenali 23,846 views gave 2 follows and 2 profile visits) | Instagram follows per 1,000 views at 7 days: Ep 3 at least 2x the average of Ep 1 and Ep 2, and at least 5 follows. Otherwise inconclusive | planned 21 Nov; wording owner APPROVED 21 Nov ("Approve as is") | closed 6 Dec | **Inconclusive (not measured)**, 6 Dec: no Instagram 7-day reading exists for Ep 1, 2 or 3 (windows closed 30 Nov-3 Dec; no Meta automation and no owner screenshots in `docs/metrics.csv`). (YouTube, not the pre-set metric, subscribe variant: Ep 3 +4 subs on ~1.3K views = ~3.1 per 1,000 at 5d vs Ep 1 ~1.0 (2 / ~1.9K) and Ep 2 ~1.8 (5 / ~2.8K) at 7d; finale + festival-day confounds; a hint only) |

Confounds, stated honestly: Karthika also has a new grade (`rose`), 1080p output and a different story, so E1 and E2
can only be read as hints, not proof. Next video: change one thing only.

**Update 13 Nov (before posting; metrics unchanged):** the video that goes out is **v3**, not the v2 these rows were written for.
v3 also changed the cut (pictures matched to each line, Shiva looking at the viewer), and Instagram gets a voice-only file with
a song added in the app while YouTube has library music baked in. So Karthika differs from the Diwali reels in at least six ways
(story, narrator, grade, resolution, cut, music). E1 and E2 keep their pre-set metrics, but any verdict must be written as
"hint only / inconclusive", and the two platforms must not be compared with each other. E3-E5 (`docs/niche-and-hooks-research.md`)
are the first experiments designed with one variable; register them here when their videos are planned.

**Check 22 Nov (weekly growth check): no verdicts yet.** No experiment's video is 7 days old (Karthika posted 16 Nov: day 6).
E1 and E2 are measured on Instagram, but `docs/posts.csv` has no Instagram post for Karthika (YouTube and Facebook only; the
15-16 Nov lesson says the Instagram one went out from the personal account with a song). Owner to confirm whether it exists and
its link; if it does not, E1/E2 have no reading and stay **inconclusive (not measured)**. E6 needs Instagram 7d readings on
28 Nov, 29 Nov and 1 Dec.

**Check 29 Nov (weekly growth check):** E1 and E2 written as inconclusive (not measured), see the table; the owner never
confirmed an Instagram Karthika post. E6: Ep 3 is 5 days old (posted 24 Nov), so no verdict yet; its 7-day Instagram reading is
due 1 Dec and none of the Tripurasura Instagram readings (Ep 1, 2 or 3) has been taken (no Meta automation; needs owner screenshots).
YouTube side of E6, not part of the verdict: subscribers per ~1,000 views (rounded Studio views) Ep 1 ~1.1 (2 / 1.9K, 7d),
Ep 2 ~1.8 (5 / 2.8K, 7d), Ep 3 with the subscribe ask ~3.1 (4 / 1.3K, 5d). Same finale and festival-day confounds apply.

Template for new rows: ID, video, variable, hypothesis, metric + threshold, status, verdict (keep / revert / inconclusive).

## E6 detail (planned 21 Nov 2026): the follow ask
Why: Instagram reach is now large but follows are near zero. 3-day readings (21 Nov), follows per 1,000 IG views:
Tenali 0.08 (2 / 23,846), SM Ep 4 0.52 (3 / 5,770), Lion 0 (0 / 226), SM Ep 3 3.4 (5 / 1,472), SM Ep 2 4.1 (1 / 244). Median 0.52.
Profile visits are tiny too (Tenali: 2), so people are not even tapping the name. Account: 23 followers on 21 Nov.

Control: Tripurasura Ep 1 and Ep 2 (same series, look, narrator and length; no follow ask). Test: Ep 3, the finale.
Changes on Ep 3 only (wording owner APPROVED 21 Nov, "Approve as is"; use exactly):
1. End card: a new line under "UmaAI Studio": `ఫాలో అవ్వండి · మరిన్ని కథలు వస్తున్నాయి`
2. Caption, line before the save line: `👉 ఇలాంటి మరిన్ని కథల కోసం @umaaivideostudio ని ఫాలో అవ్వండి.`
3. Pinned comment, posted by the owner by hand: `భాగం 1, 2 ప్రొఫైల్‌లో ఉన్నాయి 👆 తర్వాతి కథ కోసం ఫాలో అవ్వండి 🙏`
YouTube Short gets 1 and 2 with "సబ్‌స్క్రైబ్ చేయండి" instead of "ఫాలో అవ్వండి" (read separately; not part of the IG verdict).
Confounds: Ep 3 is the finale (finales may draw fans of Ep 1-2) and posts on Karthika Pournami (festival day, bigger reach).
Using a rate (per 1,000 views) handles reach; the finale effect cannot be separated. Expect "inconclusive" unless the gap is large.
If it is a hint: repeat on the next two reels before making it a rule (three references + our own test).
Reading: `metrics.py add` 7d rows for tripurasura-ep1/ep2/ep3 instagram, with follows and profile activity in notes.

## Idea (25 Nov 2026): Seedance 2.5 vs Veo on hard shots
Owner bought Higgsfield Lite Annual (100 credits/month, ~7 Seedance 2.5 clips; `docs/finance.csv`). Not started.
Plan: pick one shot type Veo keeps failing (fast action, or the same face across clips), generate it in both, and compare
cost per usable clip (Flow: 10 credits per 8 s Veo 3.1 Lite clip, ~1.5-2 tries). 25 Nov: the owner connected Higgsfield's
official connector (MCP) to Claude, so generation goes through that, not browser clicks (their fair-use automation rule is
about the website; their 'Unlimited' gens do not work over MCP, so MCP spends credits). Same approval rule as Flow: the owner
approves each batch (clips, model, credits) before Claude generates. Seedance 2.5 over MCP: 9:16, 4-30 s, start_image +
up to 30 image references (feed our Nano Banana character stills), and a cheap 480p 'draft' mode to test before finalizing.
Credit cost per clip is not shown in the catalog: read the balance before and after the first clip.
Higgsfield credits expire monthly: use them each month or the test costs more than it shows.

**Check 13 Dec (weekly growth check): no verdicts due.** E1, E2 and E6 are closed; no experiment was registered for
Gajendra Moksham Ep 1-3, so there is nothing to judge. Suggested next (not registered; owner to OK before posting):
E7, a నీతి కథ Short vs the devotional series, success metric on YouTube Studio at 7 days (views ≥ 1,000 and stayed ≥ 55%).

**Check 20 Dec (weekly growth check): no verdicts due.** No new video since Gajendra Ep 3 (10 Dec, no experiment
registered). E7 is still only a suggestion: not registered, no video made.

**Check 27 Dec (weekly growth check): no verdicts due.** Nothing posted since Gajendra Ep 3 (10 Dec, no experiment registered).
E7 is still only a suggestion: not registered, no video made. Baselines for it, since published: Tenali 4,421 views, 73.9% stayed,
93% viewed, 5 shares; the other moral story (Lion) 35 views, so one good result would not prove a genre effect.

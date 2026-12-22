# CES 2027 Closing Sequence: Handoff

Standalone HyperFrames project for the CES 2027 closing video. It is separate from the launch video in `video/launch/` and does not need to fit that video's length or frames.

## Current state

- **Version:** v6, Dec 16 2026. v2 rebuilt the video from the updated storyboard, v3 to v5 applied review rounds, and v6 applies the consolidated feedback of Dec 16: slower pacing, no headline periods, a new speed headline with a rocket at launch, a rebuilt ICS section in two scenes, a new clean room scene, an over-association explainer, a single-stat "See what you're missing" ending on 96%, constellation pillars and a balanced closing lockup. v6.1 (Dec 17) adds the ICS ring that completes as each factor arrives, renames the s02b axis to Precision ↔ Scale with the headline "Dial in precision or scale", clears the precision use cases once the scale ones appear, and removes the clean room scene. v6.2 (Dec 17) adds the licensed music and puts every scene start on its bar lines. v6.3 (Dec 21) levels the closing wordmarks and re-cuts the music at the correct tempo so the joins no longer stumble.
- **Length:** 155.5 s, 1920x1080, 30 fps.
- **Render:** the latest MP4 in `renders/`, with music. Re-render with `npm run render`.
- **Check:** `npx hyperframes check` passes with 0 errors. The remaining warnings:
  - `text_below_floor`: the footnotes and source lines are 18 to 24 px. They are deliberately small.
  - `line_unread`: false positives on the s04 "Up to" label and the s01 headlines and supporting copy. Snapshots show all of them on screen for their full beats.
  - `dead_stretch`: possible on the held beats of s02b. The slider handle pulses to keep them alive.
- **Audience:** external. Do not add personal information, internal notes, or internal wording to the on-screen text or footnotes.
- **Brand:** Adstra brand guidelines 2025. Use the Adstra logo only. Do not use the Conexa logo.

## Scene timeline

Each scene starts 0.5 s before the previous one ends and wipes in over it (circle or edge reveal), so there are no hard cuts. The scenes alternate between lanes 0 and 1, and later scenes sit higher in z-order.

| Scene | Start | Dur | Section | What happens |
|---|---|---|---|---|
| s00-intro | 0 s | 6.77 s | Intro | Constellation on near-black purple: stars with soft halos, a few twinkling. "Better identity changes what's possible" then "Let us show you". The brand gradient blooms and the camera zooms into s01. |
| s01-faster | 6.27 s | 15.51 s | Speed and time to value | "Identity resolution at unprecedented speed" with "Early testing reduced identity resolution processing time to just 17 minutes". A clock rewinds 3.5 hours → 17 minutes. Then "Faster time to value": "6 weeks" is shown from the start (it never counts up), progress travels signature → implementation → week 6, and a rocket above "Launch" lifts off. |
| s02-control | 21.28 s | 17.65 s | Greater transparency and control (ICS) | Matches the ICS sell sheet: ICS score at the center with Recency, Frequency, Cardinality, Congruency and Signal Integrity around it. A five-segment ring around ICS completes one segment per factor, then signals flow in. Then the score range "1.0 – 6.0": a marker sweeps the scale in tenths and example linkages land at 1.2, 2.2, 3.4, 4.7 and 5.6. Lower is stronger. |
| s02b-criteria | 38.43 s | 17.65 s | Dial in precision or scale | Connections sorted along a Precision ↔ Scale axis by ICS score. A threshold slider at 1.8 lights the strongest ones ("Greater precision" with use cases), then widens to 5.4 ("Expanded reach" with use cases; the precision panel then clears), then settles at 3.4 on the takeaway about balancing precision and scale. Use cases come from the sell sheet. |
| s03-composable | 55.58 s | 15.51 s | Flexible composability | Conexa™ hub with Snowflake, Databricks, Google BigQuery and "Your data". A boundary for zero data egress holds identity resolution, enrichment and clean room collaboration. The environment connects to six marketing outcomes. (The separate clean room scene was removed in v6.1.) |
| s04-coverage | 70.59 s | 15.51 s | The difference is in the data | HEM (5.7x), MAID (82%), IP (4.6x), each held longer. |
| s05-quality | 85.59 s | 32.66 s | Data quality and over-association | "But a match is only part of the story", then a new explainer: what over-association is, why it hurts (wrong people, inflated reach, weaker measurement), and "More associations don't mean more accurate identity". Then the three vendor comparisons, ending on "More accurate connections. More meaningful reach". |
| s06-incremental | 117.75 s | 19.87 s | See what you're missing | Up to 14x (Adstra expands), then it steps away; lights down and Adstra's exclusive IDs glow for 13.9 million incremental IDs; that steps away and "96% of the IDs identified were exclusive to Adstra" fills the screen. The "nearly 4x" comparison was removed. |
| s07-closing | 137.12 s | 18.38 s | Three pillars and closing | The pillars are three glowing stars on one constellation line, each with its own icon (no numbers, no gold bars), plus the Best Identity Technology award. Then the Adstra logo alone, held about 5 s. |

Scene files live in `compositions/`. `index.html` is the root timeline and references each scene with `data-composition-src`. Each scene's ids are prefixed (`s1-`, `s2-` and so on) so selectors never collide.

## Look rules (from review, Dec 15)

- Brand gradients from the 2025 guide. The swatch puts the light stop top-left and the dark stop bottom-right, which is `135deg` in CSS.
  - Purple gradient `linear-gradient(135deg, #9747ff, #5b2b99)`: the backgrounds of s00, s02, s04 and s07, the s03 hub and outcome cards, and the dark state of s06.
  - Light purple gradient (`#eadaff` → `#9747ff`): the s03 boundary fill and the s01 dial face.
- **No gold text on purple.** Gold is for accents and icons only: icons, dots, sparks, rules and the lock.
- **No periods** at the end of headlines, captions, stats or labels. Footnotes keep them. Text on purple is white or lavender (`#eadaff`, `#c9a6ff`).
- The ™ after Conexa is set small (`.tm`, about 0.3 to 0.5 em, raised).

## Illustrative visuals

The icon and dot counts are not data. They keep the ratios of the claims and are labeled "illustrative" in the footnotes:
- s04 icons: HEM 46 vs 8 (5.75x), MAID 40 vs 22 (1.82x), IP 46 vs 10 (4.6x).
- s05 crowded panels are capped at 115 to 170 drawn satellites. The numbers shown are the real observed maximums.
- s06 dots: 360 Adstra dots and 70 per competitor.

## Assets

- `assets/brand/adstra-logo-white.svg`: white Adstra logo, used on the s07 lockup.
- `assets/brand/adstra-logo-purple.svg`: purple Adstra logo (not used in v2). Purple is `#461478` (brand guide Deep Purple). The gold counter is `#f9ac42` as provided; the guide's Gold Standard is `#FDB514`.
- `assets/partners/`: Snowflake (SVG), Databricks (PNG), Google BigQuery (SVG), and AdExchanger 2026 Awards (PNG), all from the Drive "Partner Assets" folder. `snowflake-logo-cropped.svg` and `google-bigquery-cropped.svg` are the same artwork with the empty canvas trimmed (viewBox only), so the logos can be sized properly. The originals are unchanged.
- `assets/fonts/Manrope-Variable.ttf`: Manrope, OFL. `OFL.txt` still needs to be copied in from the Drive font folder.

## Open decisions

1. **"Conexa™" text** appears in the s00 kicker and the s03 hub. The s07 ending shows the Adstra logo only. The updated storyboard puts "Conexa at the center", so it is kept as a product name. The Conexa logo is not used.
2. **Trademark footnote** in s03 now covers all three platforms: "Snowflake is a trademark of Snowflake Inc. Databricks is a trademark of Databricks, Inc. Google BigQuery is a trademark of Google LLC." Legal should confirm the wording. s07 now shows only the AdExchanger Awards mark, without a notice.
3. **Gold color:** the purple logo file's gold counter is `#f9ac42`; the brand guide specifies `#FDB514`. Decide whether to update the file.
4. **s05 footnote** includes "Observed results of this evaluation, not universal association limits." This was approved to keep.
5. **s07 closing card** was reworked in v6 per review and is kept.
6. **s03 outcome labels:** confirmed by the user (six marketing outcomes).
7. **Music (done in v6.2, re-cut in v6.3):** Adobe Stock 578411260 "Upbeat Corporate Music", licensed. The track is 111 BPM; `assets/audio/ces-closing-music.m4a` is time-stretched 0.84% (pitch unchanged) to 112 BPM so one bar = 2.144 s and bar lines fall on 1.979 + 2.144·k, the grid the scene starts use. It is extended from 2:07 to 2:38 with two phrase-aligned repeats: section B plays twice (12 bars, join at 1:02.0) and the second chorus phrase repeats its first half (4 bars, join at 2:10.6). Both joins sit on downbeats with 120 ms crossfades, and the beat stays even through them. v6.2 had assumed 112 BPM, so its three joins (0:32, 1:00, 2:08) skipped 40–150 ms of beat; v6.3 fixes that. The breakdown sits under the over-association explainer (about 1:28–1:45), the chorus returns at 1:44.9, and the outro begins about 2:27.8, just after the lockup. The audio fades out over the last 2 s. The bass drops out briefly around 1:41 as a build into the chorus; that is part of the original arrangement. If any scene changes length, keep the starts on the grid 1.979 + 2.144·k. The original licensed WAV is not in the repo.
8. **Intro copy:** "Better identity changes what's possible / Let us show you" from the user.
9. **ICS scenes (v6):** the factor descriptions follow the sell sheet graphic; the example scores (1.2 to 5.6), the dot field and the use-case chips are illustrative and labeled so in s02b. Confirm the s02b headline and takeaway wording.
10. **Clean room:** the standalone scene was removed in v6.1 at review. Clean room collaboration remains a pill inside the s03 cloud environment.

## Working rules

- After any change to a composition, run `npx hyperframes check`, then look at the affected frames with `npx hyperframes snapshot --at <seconds>`. Do not rely on the check alone.
- Everything random is seeded (mulberry32) so renders are identical. Do not use `Math.random()`.
- Keep `.hyperframes/` and `node_modules/` out of commits. `.gitignore` covers them.
- The HyperFrames CLI is pinned to `hyperframes@0.10.39` in `package.json`.

## Sources

- Review: consolidated feedback of Dec 16, 2026, and the ID Connection Strength sell sheet.
- Storyboard: Google Doc "Conexa Video for CES_Closing Sequence" (updated version, Dec 2026).
- Brand: Drive folder "Brand" (Adstra Brand Guidelines 2025 PDF, logo files, Manrope font folder, Partner Assets folder).

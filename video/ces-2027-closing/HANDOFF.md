# CES 2027 Closing Sequence: Handoff

Standalone HyperFrames project for the CES 2027 closing video. It is separate from the launch video in `video/launch/` and does not need to fit that video's length or frames.

## Current state

- **Version:** v5, Dec 15 2026. v2 rebuilt the video from the updated storyboard, v3 applied the first round of review notes, v4 added the suspense intro copy, the six marketing outcomes and the AdExchanger-only award. v5 adds the glowing constellation intro, a smaller trademark footnote, slower s05 and s07, gray competitor dots and a reworked text column in s06.
- **Length:** 96.5 s, 1920x1080, 30 fps.
- **Render:** the latest MP4 in `renders/` (silent). Re-render with `npm run render`.
- **Check:** `npx hyperframes check` passes with 0 errors. The remaining warnings:
  - `film_silent`: no music bed has been added yet.
  - `text_below_floor`: the footnotes and source lines are 23 to 24 px. They are deliberately small.
  - `line_unread`: false positives on the s04 "Up to" label and the s01 headline and captions. Snapshots show all of them on screen for their full beats.
- **Audience:** external. Do not add personal information, internal notes, or internal wording to the on-screen text or footnotes.
- **Brand:** Adstra brand guidelines 2025. Use the Adstra logo only. Do not use the Conexa logo.

## Scene timeline

Each scene starts 0.5 s before the previous one ends and wipes in over it (circle or edge reveal), so there are no hard cuts. The scenes alternate between lanes 0 and 1, and later scenes sit higher in z-order.

| Scene | Start | Dur | Storyboard section | What happens |
|---|---|---|---|---|
| s00-intro | 0 s | 7 s | Intro (added in v3, reworded in v4) | Suspense open on near-black purple with a constellation assembling: stars with soft halos (gold halos on the gold stars), a few twinkling, joined by thin faint lines. "Better identity changes what's possible." reveals word by word, then "Let us show you." The brand gradient blooms, the network lights up, and the camera zooms through into s01. |
| s01-faster | 6.5 s | 10 s | Faster time to value | A clock rewinds 3.5 hours → 17 minutes ("down from 3.5 hours" is struck out). Then a signature → implementation → launch timeline races across six weeks. The big numbers use gradient text. |
| s02-control | 16 s | 11 s | Greater transparency and control | An identity graph lights its connections level by level. **Level 1 is the strongest** (gold, thickest) and level 6 the weakest, with "Strongest"/"Weakest" legend labels. Then five validation dimensions flow into a five-segment ICS score ring. |
| s03-composable | 26.5 s | 15 s | Flexible composability (trademark footnote at 18px) | Conexa™ hub with Snowflake, Databricks, Google BigQuery and "Your data". A boundary draws around "Your cloud environment" for zero data egress, with identity resolution and enrichment inside it. The environment then shrinks left and connects directly to six marketing outcome cards with line icons: Audience Development, Activation, Analytics, Measurement, Personalization and Customer Acquisition. |
| s04-coverage | 41 s | 12 s | The difference is in the data | Three beats: HEM (5.7x), MAID (82%), IP (4.6x). Each beat has Adstra's gold icons accumulating against a competing provider's row. The third-party evaluation sentence sits in the footnote. |
| s05-quality | 52.5 s | 20.5 s (slowed in v5) | But a match is only part of the story | A statement card, then a pull back to Adstra, Vendor A and Vendor B: 2/18/735, 7/217/10, 3/190/9. Ends on "Greater coverage. Less over-association." |
| s06-incremental | 72.5 s | 13 s | See what you're missing | Three overlapping dot groups: Adstra in Electric Lavender, competitors in two grays. Adstra expands (up to 14x), the competitors merge (nearly 4x). Then the scene darkens to near-black purple, the competitor and overlap dots fade, and Adstra's exclusive dots glow for 13.9 million and 96%. Text column at x 1180, width 620. |
| s07-closing | 85 s | 11.5 s (slowed in v5) | Not in the storyboard; kept from v1 | Three pillar cards and one featured award, Best Identity Technology (2026 AdExchanger Awards). Then the Conexa™ + Adstra lockup with a smaller ™. Snowflake was removed from this slide. |

Scene files live in `compositions/`. `index.html` is the root timeline and references each scene with `data-composition-src`. Each scene's ids are prefixed (`s1-`, `s2-` and so on) so selectors never collide.

## Look rules (from review, Dec 15)

- Brand gradients from the 2025 guide. The swatch puts the light stop top-left and the dark stop bottom-right, which is `135deg` in CSS.
  - Purple gradient `linear-gradient(135deg, #9747ff, #5b2b99)`: the backgrounds of s00, s02, s04 and s07, the s03 hub and outcome cards, and the dark state of s06.
  - Light purple gradient (`#eadaff` → `#9747ff`): the s03 boundary fill and the s01 dial face.
- **No gold text on purple.** Gold is for accents and icons only: headline periods, icons, dots, bars, rules and the lock. Text on purple is white or lavender (`#eadaff`, `#c9a6ff`).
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

1. **"Conexa™" text** appears in the s00 kicker, the s03 hub and the s07 lockup. The updated storyboard puts "Conexa at the center", so it is kept as a product name. The Conexa logo is not used.
2. **Trademark footnote** in s03 now covers all three platforms: "Snowflake is a trademark of Snowflake Inc. Databricks is a trademark of Databricks, Inc. Google BigQuery is a trademark of Google LLC." Legal should confirm the wording. s07 now shows only the AdExchanger Awards mark, without a notice.
3. **Gold color:** the purple logo file's gold counter is `#f9ac42`; the brand guide specifies `#FDB514`. Decide whether to update the file.
4. **s05 footnote** includes "Observed results of this evaluation, not universal association limits." This was approved to keep.
5. **s07 closing card** is not in the updated storyboard, which ends on "96% exclusive to Adstra." Keep it, or cut it if the closing sequence hands back to the main video.
6. **s03 outcome labels:** confirmed by the user (six marketing outcomes).
7. **Music:** the user is researching a track. When a file or link is provided, measure its BPM, snap the scene starts to bars, and add an `<audio>` element to `index.html` on lane 2. This clears `film_silent`.
8. **Intro copy:** "Better identity changes what's possible. / Let us show you." from the user.

## Working rules

- After any change to a composition, run `npx hyperframes check`, then look at the affected frames with `npx hyperframes snapshot --at <seconds>`. Do not rely on the check alone.
- Everything random is seeded (mulberry32) so renders are identical. Do not use `Math.random()`.
- Keep `.hyperframes/` and `node_modules/` out of commits. `.gitignore` covers them.
- The HyperFrames CLI is pinned to `hyperframes@0.10.39` in `package.json`.

## Sources

- Storyboard: Google Doc "Conexa Video for CES_Closing Sequence" (updated version, Dec 2026).
- Brand: Drive folder "Brand" (Adstra Brand Guidelines 2025 PDF, logo files, Manrope font folder, Partner Assets folder).

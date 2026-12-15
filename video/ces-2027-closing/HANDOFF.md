# CES 2027 Closing Sequence: Handoff

Standalone HyperFrames project for the CES 2027 closing video. It is separate from the launch video in `video/launch/` and does not need to fit that video's length or frames.

## Current state

- **Version:** v2, rebuilt Dec 15 2026 from the updated storyboard ("Conexa Video for CES_Closing Sequence for Opus").
- **Length:** 85.5 s, 1920x1080, 30 fps.
- **Render:** the latest MP4 in `renders/` (silent). Re-render with `npm run render`.
- **Check:** `npx hyperframes check` passes with 0 errors. The remaining warnings:
  - `film_silent`: no music bed has been added yet.
  - `text_below_floor`: the footnotes and source lines are 23 to 24 px. They are deliberately small.
  - `line_unread`: a false positive on the persistent "Up to" label in s04. The frames show it on screen from 38.9 s onward.
- **Audience:** external. Do not add personal information, internal notes, or internal wording to the on-screen text or footnotes.
- **Brand:** Adstra brand guidelines 2025. Use the Adstra logo only. Do not use the Conexa logo.

## Scene timeline

Each scene starts 0.5 s before the previous one ends and wipes in over it (circle or edge reveal), so there are no hard cuts. The scenes alternate between lanes 0 and 1, and later scenes sit higher in z-order.

| Scene | Start | Dur | Storyboard section | What happens |
|---|---|---|---|---|
| s01-faster | 0 s | 10 s | Faster time to value | A clock rewinds 3.5 hours → 17 minutes ("down from 3.5 hours" is struck out). Then a signature → implementation → launch timeline races across six weeks while the counter ticks to "6 weeks". |
| s02-control | 9.5 s | 11 s | Greater transparency and control | An identity graph (people, households, HEM/MAID/IP chips) lights its connections level by level, 1 to 6, with a strength legend. Then five validation dimensions flow into a five-segment ICS score ring. |
| s03-composable | 20 s | 16 s | Flexible composability | Conexa™ hub with Snowflake, Databricks and Google BigQuery\* and "Your data". A boundary draws around "Your cloud environment" for zero data egress, with identity resolution and enrichment inside it and a lock on the edge. The environment then shrinks left and connects to Native Applications, Data Delivery and Data Enhancement, then to "Your tech stack". |
| s04-coverage | 35.5 s | 14 s | The difference is in the data | Third-party evaluation copy, then three beats: HEM (5.7x), MAID (82%), IP (4.6x). Each beat has Adstra icons accumulating against a competing provider's row. |
| s05-quality | 49 s | 15.5 s | But a match is only part of the story | A statement card, then a pull back to three panels (Adstra, Vendor A, Vendor B). IPs per individual 2/18/735, individuals per device 7/217/10, households per device 3/190/9. Ends on "Greater coverage. Less over-association." with Adstra highlighted. |
| s06-incremental | 64 s | 13 s | See what you're missing | Three overlapping dot groups. Adstra expands (up to 14x), the competitors merge (nearly 4x). Then the lights go down and Adstra's exclusive dots turn gold for 13.9 million incremental IDs and 96% exclusive. |
| s07-closing | 76.5 s | 9 s | Not in the storyboard; kept from v1 | Three pillar cards and industry recognition (AdExchanger, Snowflake), then the Conexa™ + Adstra lockup. |

Scene files live in `compositions/`. `index.html` is the root timeline and references each scene with `data-composition-src`. Each scene's ids are prefixed (`s1-`, `s2-` and so on) so selectors never collide.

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

1. **"Conexa™" text** appears in the s03 hub and the s07 lockup. The updated storyboard puts "Conexa at the center", so it is kept as a product name. The Conexa logo is not used.
2. **BigQuery trademark footnote** in s03 (`*Google BigQuery is a trademark of Google LLC.`) is a placeholder. Legal should confirm the wording.
3. **Gold color:** the purple logo file's gold counter is `#f9ac42`; the brand guide specifies `#FDB514`. Decide whether to update the file.
4. **s05 footnote** includes "Observed results of this evaluation, not universal association limits." This was approved to keep.
5. **s07 closing card** is not in the updated storyboard, which ends on "96% exclusive to Adstra." Keep it, or cut it if the closing sequence hands back to the main video.
6. **s03 tech-stack labels** (Analytics, Activation, Measurement, Customer data) are generic placeholders for "existing technology infrastructure". Confirm or replace them.
7. **Music:** the user is researching a track. When a file or link is provided, measure its BPM, snap the scene starts to bars, and add an `<audio>` element to `index.html` on lane 2. This clears `film_silent`.

## Working rules

- After any change to a composition, run `npx hyperframes check`, then look at the affected frames with `npx hyperframes snapshot --at <seconds>`. Do not rely on the check alone.
- Everything random is seeded (mulberry32) so renders are identical. Do not use `Math.random()`.
- Keep `.hyperframes/` and `node_modules/` out of commits. `.gitignore` covers them.
- The HyperFrames CLI is pinned to `hyperframes@0.10.39` in `package.json`.

## Sources

- Storyboard: Google Doc "Conexa Video for CES_Closing Sequence" (updated version, Dec 2026).
- Brand: Drive folder "Brand" (Adstra Brand Guidelines 2025 PDF, logo files, Manrope font folder, Partner Assets folder).

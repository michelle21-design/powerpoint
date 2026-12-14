# CES 2027 Closing Sequence: Handoff

Standalone HyperFrames project for the CES 2027 closing video. It is separate from the launch video in `video/launch/` and does not need to fit that video's length or frames.

## Current state

- **Length:** 66 s, 1920x1080, 30 fps.
- **Render:** `renders/ces-2027-closing_2026-12-14_23-32-38.mp4` (silent, 5.7 MB). Re-render with `npm run render`.
- **Check:** `npx hyperframes check` passes with 0 errors. The only warning is `film_silent`, because no music bed has been added yet.
- **Audience:** external. Do not add personal information, internal notes, or internal wording to the on-screen text or footnotes.
- **Brand:** Adstra brand guidelines 2025. Use the Adstra logo only. Do not use the Conexa logo.

## Scene timeline

| Scene | Start | Dur | Content |
|---|---|---|---|
| s01-faster | 0 s | 9 s | "Get from data to opportunity faster." Timer 3.5 hours to 17 minutes; 6 weeks |
| s02-control | 9 s | 10 s | Identity connection levels, signal validation, zero data egress |
| s03-composable | 19 s | 7 s | "Identity on your terms." Platform logos (Snowflake, Databricks, Google BigQuery) with delivery models |
| s04-coverage | 26 s | 8 s | "The difference is in the data." HEM 5.7x, MAID 82%, IP 4.6x |
| s05-quality | 34 s | 12 s | "A match is only part of the story." Association comparisons |
| s06-incremental | 46 s | 11 s | "See what you're missing." Venn diagram, 13.9 million |
| s07-closing | 57 s | 9 s | Three value points, industry recognition (AdExchanger, Snowflake), brand block |

Scene files live in `compositions/`. `index.html` is the root timeline and references each scene with `data-composition-src`.

## Assets

- `assets/brand/adstra-logo-white.svg`: white Adstra logo, used on the s07 brand block.
- `assets/brand/adstra-logo-purple.svg`: purple Adstra logo. Purple is `#461478` (brand guide Deep Purple). The gold counter is `#f9ac42` as provided; the guide's Gold Standard is `#FDB514`.
- `assets/partners/`: Snowflake (SVG), Databricks (PNG), Google BigQuery (SVG), and AdExchanger 2026 Awards (PNG), all from the Drive "Partner Assets" folder.
- `assets/fonts/Manrope-Variable.ttf`: Manrope, OFL. `OFL.txt` still needs to be copied in from the Drive font folder.

## Open decisions

1. **"Conexa™" text** appears in the s03 hub and the s07 brand block. Decide whether to remove it or keep it as a product name. The Conexa logo is not used.
2. **BigQuery trademark footnote** in s03 (`*Google BigQuery is a trademark of Google LLC.`) is a placeholder. Legal should confirm the wording.
3. **Gold color:** the purple logo file's gold counter is `#f9ac42`; the brand guide specifies `#FDB514`. Decide whether to update the file.
4. **s05 footnote** includes "Observed results of this evaluation, not universal association limits." This was approved to keep.
5. **Music:** the user is researching a track. When a file or link is provided, measure its BPM, snap the scene cuts to the beat, and add an `<audio>` element to `index.html`. This clears `film_silent`.

## Working rules

- After any change to a composition, run `npx hyperframes check`, then look at the affected frames with `npx hyperframes snapshot --at <seconds>`. Do not rely on the check alone.
- Keep `.hyperframes/` and `node_modules/` out of commits. `.gitignore` covers them.
- The HyperFrames CLI is pinned to `hyperframes@0.10.39` in `package.json`.

## Sources

- Storyboard: Google Doc "Conexa Video for CES_Closing Sequence".
- Brand: Drive folder "Brand" (Adstra Brand Guidelines 2025 PDF, logo files, Manrope font folder, Partner Assets folder).

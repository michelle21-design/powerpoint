# Conexa for BigQuery launch video: handoff

## Where things are (v2, Dec 12 2026)

- **Composition:** `video/launch/index.html` (HyperFrames, 1920x1080, 30 fps, 31.07 s). The root holds only scene hosts, the HUD and the audio. Each scene is its own file in `video/launch/compositions/`:
  - `before.html`: the duplicate records, their merge, and the hook
  - `intro.html`: the lockup, the dot sphere and the 260MM+ counter
  - `easy.html`: "As easy as 1, 2, 3"
  - `configure.html`, `match.html`, `results.html`: the three steps
  - `bq.html`: the click, the zoom-through and the BigQuery table
  - `logo.html`: the end card
  - `cta.html`: Patrick
  - `hud.html`: the persistent frame labels, timecode and bar counter
- **Brief:** `video/launch/SPEC.md` has every shot, colour, type size and ease. Update it when the film changes.
- **Read before editing:** `video/launch/AGENTS.md`. The HyperFrames skills (`hyperframes`, `hyperframes-cli`, `hyperframes-registry`, `media-use`) are installed in `~/.claude/skills`. Run the CLI through `node ~/.claude/skills/hyperframes/scripts/plugin-cli.mjs <command>` from `video/launch`.
- **Latest render:** `video/launch/renders/launch_2026-12-12_13-07-12.mp4` (31.1 s, 1920x1080, 30 fps, h264 + AAC). The mix measures −14.6 LUFS integrated with a true peak of −2.7 dBTP and no clipping.
- **v1 (the flat 20 s cut):** saved at `video/reference/v1/index.html`. Its renders were moved to the Trash on Dec 12.
- **Research:**
  - `video/reference/NOTES.md`: the breakdown of the reference showreel and the user's decisions
  - `video/reference/MUSIC.md`: the music, the sound effects and their sync offsets
  - `video/reference/example-showreel.mp4`: the reference video itself

## Assets

- **Brand:** `assets/brand/conexa-logo.png` and `assets/brand/conexa-bigquery-lockup.png`, copied from `web/src/assets/` (`conexa.png` and `conexa-bigquery-header.png`). Never redraw the logo.
- **Font:** `assets/fonts/Manrope-Variable.ttf`, plus `OFL.txt`. Downloaded from google/fonts with the user's OK. The web app's CSS names Manrope but never loads it.
  - The rebuilt product UI uses Inter, because the app renders in a system sans.
  - The HUD uses JetBrains Mono.
  - Both are bundled with HyperFrames.
- **Colours:** from `web/src/style.css` and the logos:
  - deep #461478, header purple #541577, electric #9747FF, violet #8125DE
  - lavender #EADAFF, paper #F6F9FC, gold #FCB903
- **Screens:**
  - Rebuilt from `02`/`03` with their real labels.
  - `04-bigquery-output.png` is used as is.
  - `01-home.png` is no longer used.
- **Audio** (`assets/audio/`):
  - `music-final-31s.wav`: the music edit.
  - `whoosh-a/b/c.wav`: the user's whoosh at three pitches, rotated so no two cuts repeat.
  - `click.wav`: the user's mouse click.
  - `raising-me-higher.mp3`: the full track.
  - `score.wav` and `music.wav`: the old v1 placeholders, now unused.

## Timing

- Music: "Raising Me Higher" (Mixkit #34) at 110.08 BPM. Bar n starts at `0.005 + (n-1) * 2.1802` s.
- The edit plays song bars 1–9, then jumps to song bar 39. On Dec 12 the splice was re-cut so that both downbeats land exactly at **19.627 s**. The first version was 40 ms late after the jump. The command is in `NOTES.md`.
- The click on "Open results in BigQuery" lands on that splice downbeat. "Contact Patrick today" lands on the song's final hit at 28.347 s.
- Each whoosh's peak sits about one frame after its picture move. Each `<audio>` in `index.html` has the timing written into it.

## Commands

```bash
cd /Users/jj-work/Documents/0src/conexa-bq/video/launch
node ~/.claude/skills/hyperframes/scripts/plugin-cli.mjs check --json
node ~/.claude/skills/hyperframes/scripts/plugin-cli.mjs snapshot --at 3.4,9.9,19.7,28.7
node ~/.claude/skills/hyperframes/scripts/plugin-cli.mjs render
```

## Decisions made

- Product name "Conexa". The stat is "260MM+ verified U.S. adults". Internal audience, 16:9 only, no voiceover.
- Energy is 7/10 against the reference. The motion: flat colour slams on the beat, 3D tilt only as UI cards enter (they settle flat to be read), data-flow graphics, and the key screens rebuilt in HTML.
- Fonts: Manrope for display type. A mono font only for the small HUD labels (the user approved this).
- A "before" beat (four duplicate records resolve into one person) opens the film. The records are illustrative, not real people.
- The closing line keeps the user's wording, with "Your" capitalized. Patrick has no last name, title or contact method.

## Open items

1. **Reading-time warnings.** `check` reports no errors. It warns that some secondary text holds under its reading floor: the record-card details, "Same person?", the Configure column list and the last two "Complete (0:xx)" statuses. Each beat is one 2.18 s bar, so this is the cost of the 7/10 pace. The hook, the headlines and the call to action all hold long enough.
2. **Patrick's photo.** Confirm with Patrick before the video goes beyond an internal demo.
3. **Screen details.** The BigQuery screenshot shows test table names (`test2_0a3135…`). The user is fine with that for internal use.
4. **Mix measured, not heard.** Someone should listen to the final render.

## Cleanup (Dec 12 2026)

The leftovers were moved, not deleted, to `~/.Trash/conexa-video-leftovers-2026-12-12/`: the v1 renders, `score.wav` and `music.wav`, the duplicate `video/assets/` screenshots, and the track's original download from `web/dist/assets/`. The project keeps its own copy of the track at `video/launch/assets/audio/raising-me-higher.mp3`.

# Reference: "Claude motion reel" (the user's example)

- File: `example-showreel.mp4`. 15.06 s, 1920x1080, 60 fps, with audio.
- Source: an X post from @RoundtableSpace (Sep 28 2026), apparently reposting @stephanlivera. Claude Opus 5.5 on max effort made it from one prompt: a 15-second motion showreel that "goes all out". No tool is named.
- Contact sheets: `frames/sheet_01.jpg` (0–7.5 s) and `frames/sheet_02.jpg` (7.5–15 s), 4 frames per second, read left to right.
- We take its **motion and density**, not its colors or fonts. Conexa keeps its own palette and type.

## What makes it feel expensive

1. **Locked to the music grid.** The HUD reads "128 BPM · BAR 2/8". Every scene change, slam and color flip lands on a beat. At 128 BPM one bar is about 1.9 s, so a new idea arrives about every bar.
2. **No hard cuts.** Scene detection finds no cut above 0.25, so every change is a transition. A dot grows into a ring, then a starburst. A shape morphs into the next shape. A pattern resolves into a 3D dot plane, which becomes a sphere, which becomes a torus.
3. **Persistent HUD chrome.** Corner brackets, a small mono label row (name · reel · year, plus a scene label such as "02 — EASING"), a running timecode, FPS, BPM, a bar counter, and a progress line along the bottom. It makes the frame feel like an instrument and holds the piece together across color changes.
4. **Motion blur and ghost trails** on anything fast: letters smear in, dots leave onion-skin trails, and tick marks show the spacing of the easing.
5. **Kinetic type with full-bleed color slams.** One word per beat ("EASE / IN. / EASE / OUT. / NEVER / LINEAR."), each on a new background color, ending on a colored period. Words repeat into a tiled texture, then snap back to a single word.
6. **A rhythm of scale.** A tiny dot, then a full-frame word, then a fine diagram, then a full-frame pattern. Big and small alternate so the eye never rests.
7. **Detail you can read on a pause.** Small mono annotations ("SAME DISTANCE · SAME DURATION (0.94s)", coordinates, labels) reward a second look.
8. **Generative systems.** A Truchet tile field with a color wave rippling through it, and a 3D point cloud that morphs between shapes. They are code-driven, not static images.
9. **Two-font system.** A heavy display sans, an italic serif accent ("motion designer"), and a mono for the HUD.
10. **Logo lockup outro.** The mark and wordmark resolve in a particle burst, with a small info row underneath.

## How it maps to Conexa

| Reference technique | Conexa version |
| --- | --- |
| HUD chrome | `CONEXA · FOR BIGQUERY — 2026`, a scene label per beat (`01 — HOOK`, `03 — MATCH`), timecode, BPM and bar counter, gold progress line |
| Color slams on the beat | Deep purple, paper, violet and gold fields flip on the beat |
| Kinetic one-word type | `CONFIGURE.` `MATCH.` `RESULTS.`, each with a gold period, in Manrope ExtraBold |
| Shape morphing | Messy duplicate records (J. Smith / Jon Smith / John Smyth) blur together and morph into one resolved entity: the entity-resolution moment |
| 3D point cloud | 260MM+ as a dot sphere of U.S. adults with a counter ticking up; dots link to the input rows |
| Truchet pattern wave | A network of record nodes linking up, with a violet-to-gold wave as matching runs |
| Easing diagram with trails | The 5 pipeline stages as tracks: a dot travels each one, leaving trails, and checks off |
| Ghost trails / blur | Rebuilt UI cards fly in with motion blur, tilt in 3D, and the camera pushes in to "Open results in BigQuery" |
| Logo lockup outro | The Conexa mark plus "for BigQuery" resolve in a particle burst; the Patrick CTA follows |

## Decisions for the rebuild (Dec 12 2026)

- Length: 30 s, 16:9 only.
- Fonts: Manrope (the web app's brand font) for everything. A mono font is allowed for the small HUD labels only.
- Colors: the existing Conexa palette (deep purple, purple, violet, gold, paper).
- Audience: internal, so the screenshots don't need any details blurred.
- No voiceover: music and on-screen text only.
- No logo SVG exists. Rebuild the wordmark in type, or trace it from the screenshots.
- Add a "before" beat: messy duplicate records resolving into one person.
- Energy: 7 out of 10 against the reference.
- Motion: 3D UI camera moves, data-flow graphics, and key screens rebuilt in HTML.
- Music: **"Raising Me Higher" by Ahjay Stelino (Mixkit #34, Mixkit Stock Music Free License)**, chosen by the user over the shortlist in [MUSIC.md](MUSIC.md).

## Music analysis: Raising Me Higher

- File: `video/launch/assets/audio/raising-me-higher.mp3`, 97.6 s. The user's original copy is at `web/dist/assets/mixkit-raising-me-higher-34.mp3`, inside the web app's build output.
- Tempo **110 BPM**: one beat is 0.545 s, one bar is 2.180 s. The first downbeat is at 0.005 s.
- Bar n starts at `0.005 + (n-1) * 2.1802` s.
- Song structure (from the spectrogram):
  - Bar 1 (0–2.18): a sparse pickup.
  - The full groove starts at bar 2 (2.18 s), and sections change every 8 bars: 19.63, 37.10, 54.55, 71.95.
  - The last section (71.95–89.4) adds a rising synth line; it's the climax.
  - Bar 42 (89.4–91.6) is the final bar. The last hit at bar 43 (91.6 s) decays to silence by about 94 s.
- **Final music: `video/launch/assets/audio/music-final-31s.wav`** (31.1 s, 48 kHz). The user chose it over a 33 s alternative. It's spliced on a downbeat with a 40 ms crossfade:
  - It plays the song's bars 1–9 (0–19.63 s).
  - Then it jumps to song bar 39 (82.85 s) and plays through to the natural ending, with a 0.6 s fade at the very end.
  - The composition should run 31.1 s.
- To rebuild it: `ffmpeg -i raising-me-higher.mp3 -filter_complex "[0:a]atrim=0:19.647,asetpts=PTS-STARTPTS[a];[0:a]atrim=82.834:94.3,asetpts=PTS-STARTPTS,afade=t=out:st=10.866:d=0.6[b];[a][b]acrossfade=d=0.04:c1=tri:c2=tri" -ar 48000 music-final-31s.wav`
- Re-cut on Dec 12 2026, during the build. The first cut put song bar 39's downbeat 40 ms after video 19.627 s, which would have doubled the hit. Both downbeats now land at 19.627 s. The edit is 31.07 s long.
- Add SFX (whooshes, impacts, a click) as separate layers on top. Don't mix them into the music file.

### Draft beat map (31.1 s edit)

In the video, beats fall every 0.545 s and bars start at `0.005 + (n-1) * 2.1802` s.

| Video time | Video bar | Song | Beat |
| --- | --- | --- | --- |
| 0.00–2.18 | 1 | Pickup | Cold open: messy duplicate records appear |
| 2.18–6.54 | 2–3 | Groove starts | The "before" beat: the duplicates collide and resolve into one person |
| 6.54–10.90 | 4–5 | Section A | "Introducing Conexa for BigQuery", with a dot sphere and a 260MM+ counter |
| 10.90–13.08 | 6 | Section A | "As easy as 1, 2, 3." |
| 13.08–15.27 | 7 | Section A | `CONFIGURE.` slam, then the rebuilt input UI in 3D |
| 15.27–17.45 | 8 | Section A | `MATCH.` slam, then the 5 pipeline stages checking off |
| 17.45–19.63 | 9 | End of A, with a fill | `RESULTS.` slam, then the cursor heads for "Open results in BigQuery" |
| 19.63 | splice | Jump into the climax | The click lands on this downbeat and the BigQuery table bursts in |
| 19.63–23.99 | 10–11 | Climax (song bars 39–40) | Rows stream into the BigQuery table; "on a table directly in your account" |
| 23.99–26.17 | 12 | Climax (song bar 41) | Conexa wordmark lockup |
| 26.17–28.35 | 13 | Final bar (song bar 42) | Patrick CTA builds in |
| 28.35–31.1 | final hit | Decay | "Contact Patrick" lands on the final hit; hold to the end |

## Build notes

- Choose the music first, then cut to its BPM. At 120 BPM a bar is 2.0 s, so 30 s is exactly 15 bars.
- Motion blur in HyperFrames has to be seek-safe: use stacked ghost copies or a directional blur keyed to velocity, not CSS transitions.
- Use the `/hyperframes` and `/media-use` skills for the build. They weren't installed in the session that wrote these notes.

# CES 2027 LinkedIn clips

Short promo cuts of the CES 2027 closing video (`../ces-2027-closing`), made to get people to book a meeting at CES. Each clip opens on its hook from the first frame, so it works with the sound off, and ends on the same call-to-action card.

- **Format:** 4:5 vertical, 1080 × 1350, 30 fps, MP4 with music.
- **Call to action (`compositions/li-cta.html`, 6 s):** "Meet us at CES", "Adstra Suite at the Cosmopolitan, Las Vegas" and "Reach out to book a meeting", with the Conexa™ | Adstra lockup.
- **Music:** the licensed track from the main video (Adobe Stock 578411260, cleared for social), cut on bar lines with a 0.3 s fade-in and a 1.5 s fade-out.

| # | Clip | Root file | Length | Hook | Music starts at |
|---|------|-----------|--------|------|-----------------|
| 1 | Over-association | `clips/clip-01-overassociation.html` | 33.9 s | More matches ≠ better identity | 19.131 s (section A) |
| 2 | See what you're missing | `clips/clip-02-see-what-youre-missing.html` | 27.4 s | 96% of the IDs Adstra identified were exclusive to Adstra | 104.891 s (chorus) |
| 3 | Teaser | `clips/clip-03-teaser.html` | 25.3 s | Better identity changes what's possible | 14.843 s (2 bars before section A) |

Clips still to make, all needed before CES: ICS (transparency and control), speed (17 minutes and 6 weeks to launch), coverage (HEM, MAID and IP) and composability.

## Working on a clip

HyperFrames expects one root `index.html`, so each clip's root lives in `clips/` and is copied into place first:

```bash
scripts/use-clip.sh 02            # index.html <- clips/clip-02-*.html
npx hyperframes check
npx hyperframes snapshot --at 1,5,10
scripts/use-clip.sh 02 render     # also writes renders/ces-2027-clip-02-*.mp4
```

The check warns that the other clips' compositions are not mounted from `index.html`. That is expected.

## Rules carried over from the main video

- Adstra Brand Guidelines 2025: Adstra logo only, gold for accents and icons only (never gold text on purple), a small ™, and gradients at 135°.
- No periods at the end of headlines, captions, stats or labels. Footnotes keep theirs.
- Every stat keeps its footnote: 17 minutes "Based on early testing.", 14x, 13.9 million and 96% "Third-party visitor intelligence evaluation.", and the over-association counts the full evaluation footnote.
- Scene changes and the CTA cut land on bar lines (one bar = 2.144 s from the music start).

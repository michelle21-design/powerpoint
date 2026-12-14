# SPEC: Conexa for BigQuery launch film (v2)

GOAL: An internal viewer sees messy duplicate records become one person, watches Conexa do it in three steps inside BigQuery, and knows to contact Patrick.
OUTPUT: HyperFrames, 1920 x 1080, 30 fps, 16:9.
TIME: 31.07 s x 30 = 932 frames. Music: "Raising Me Higher" (Mixkit #34) at 110.08 BPM.
 One beat is 0.54505 s (16.35 frames), one bar is 2.1802 s. Bar n starts at 0.005 + (n-1) x 2.1802 s.
 Splice at 19.627 s: the downbeats of bar 10 and of song bar 39 coincide there.
 Bars: 1 0.00, 2 2.185, 3 4.365, 4 6.545, 5 8.726, 6 10.906, 7 13.086, 8 15.266, 9 17.446, 10 19.627,
 11 21.807, 12 23.987, 13 26.167, final hit 28.347, end 31.07.

LOOK: Medium: flat brand colour fields slammed on the beat, with the real product UI rebuilt at 1.6-2x.
 No gradients, glows or glass.
 Grounds, all from the web app's tokens and the logo files:
 deep #461478, header purple #541577 (matches the lockup PNG), electric #9747FF, violet #8125DE,
 lavender #EADAFF, paper #F6F9FC, gold #FCB903 (the lockup's x).
 Ink: #1E1E1E on light grounds, #FFFFFF on dark ones. Gold carries one meaning per frame (the resolved
 thing, the number, the name).
 Display type: Manrope 800, 150-300 px for slam words, tracking -4%. Headlines Manrope 800, 84-110 px,
 tracking -3%. Body Manrope 600, 34-44 px.
 Rebuilt UI: Inter 400/700 (the app renders in a system sans), the app's radius-8 inputs, purple-900 labels.
 HUD: JetBrains Mono 500, 18 px, caps, tracking +8%, at 70% opacity, inside the 90% action-safe box.
 Allowed only because the user's reference uses it and the user approved it: corner brackets, a scene
 label, timecode, and a BPM and bar counter.
 Logos: assets/brand/conexa-logo.png (purple on transparent) and assets/brand/conexa-bigquery-lockup.png
 (on #541577). Never redrawn.

OBJECTS: Record cards (white, radius 14, shadow 0 18 40 rgba(70,20,120,.18), a mono record id, name at 44 px,
 address and email at 26 px). The real Input Data form, pipeline stages, result buttons and BigQuery
 schema, using their real labels. A dot sphere of about 900 points representing U.S. adults. Patrick's
 photo card.

MOTION: Arrivals expo.out or power4.out (0.35-0.6 s). Camera and colour floods power2.inOut (0.4-0.6 s).
 Zoom-throughs and exits power3.in (0.25-0.35 s; exits are 40-50% of the entry).
 Slams: scale 1.25 -> 1 and blur 14 -> 0 px in 0.2 s, power4.out.
 Staggers: words 0.07 s, list rows 0.06 s.
 Render-time motion blur is on at the root.
 Landed titles hold dead still. The UI acts while it holds.

SHOTS:
 1. 0.00-2.18 paper. Four record cards slam in, one per beat, scattered at ±6°. Whoosh on beat 0.
 2. 2.18-4.36 gold field lines link the matching fields. On beat 2 the cards fly into the centre and merge
 into one resolved card with a gold check: "4 records. 1 person." Whoosh on the merge.
 3. 4.36-6.54 colour flood to deep. The hook "Would you like entity resolution on your data in BigQuery?"
 lands per word; "BigQuery?" is gold.
 4. 6.54-8.73 header purple. "Introducing" plus the real lockup PNG, wiped in by a mask. Whoosh.
 5. 8.73-10.91 the lockup carries up. The dot sphere rises and lights gold while a counter runs 0 ->
 260,000,000+ "verified U.S. adults".
 6. 10.91-13.09 "As easy as" on gold, then 1 / 2 / 3, each slammed on its own ground, one per beat.
 7. 13.09-15.27 slam CONFIGURE. (electric), whip to paper: the real Input Data form at 1.7x (enters with a
 tilt that settles flat), the values type in, then Rows and Columns fill.
 8. 15.27-17.45 slam MATCH. (deep), whip to paper: 5 real pipeline stages. A dot travels each track, then the
 row checks "Complete (0:06)" and so on, while a timer runs to 1:23.
 9. 17.45-19.63 slam RESULTS. (gold), whip to paper: the result buttons at 2x. A big cursor enters from the
 bottom right and reaches "Open results in BigQuery".
 10. 19.63-21.81 the click lands on the splice downbeat (click and whoosh). Zoom through the button; its violet
 fill becomes the ground. The real BigQuery schema comes in slightly large and settles.
 Headline: "Results land on a table directly in your account."
 11. 21.81-23.99 the camera pushes to the appended rows (L2MID, HHPERSK, InterestOutdoors), which highlight
 gold, labelled "Appended by Conexa".
 12. 23.99-26.17 paper. The real Conexa logo is performed by a mask wipe and a blur settle, with "for BigQuery"
 wiping in beside it.
 13. 26.17-31.07 deep. Patrick's photo carries in. "Want entity resolution on Your data in BigQuery?"; on the
 final hit (28.35) "Contact Patrick today" slams with Patrick in gold. Hold to the end.

BANNED: black or navy void; glow and bloom; gradients; everything fading up; text moving while read; titles
 drifting after landing; three cards in a row; the logo docked in a corner; a whoosh on every cut with
 the same take; click rings.
QA: 0.3, 1.9, 2.9, 3.9, 5.9, 7.5, 9.9, 11.0, 11.6, 12.7, 13.3, 14.6, 15.4, 16.8, 17.6, 19.4, 19.7, 20.5,
 22.8, 25.0, 27.5, 28.6, 30.8.

# Polish checklist (what separates this from typical AI video)

## Motion
- Every element enters with an ease-out and leaves with an ease-in. No linear moves, no default `ease`.
- Use 2 to 3 durations across the film (e.g. 0.25, 0.5, 0.9 s) so rhythm feels designed.
- Stagger groups by 40 to 90 ms. Lead with the most important element.
- Scene seams share direction and velocity (`/cut-the-curve`). No hard cut between unrelated motion.
- A beat of stillness before the key moment, then one decisive move.
- No idle wobble or looping float on elements that should be read.

## Type and layout
- Two font families at most. Titles 72 px or more at 1080p; body 36 px or more; nothing under 28 px.
- Keep 5% safe margins; for 9:16 keep key content out of the bottom 20% and top 10%.
- Max 7 words per on-screen line, max 2 lines. Contrast ratio 4.5:1 or better (`check` reports it).
- Numbers count up; they do not just appear.

## Color and image
- Use the theme palette roles only: background, surface, text, accent, signal. One accent per scene.
- Grade footage with `media-treatment` (LUT, grain, vignette) so all clips share one look.
- Real product screens at native sharpness; add depth with soft shadow, rounded corners, slight perspective, camera push.

## Sound
- Every visible action (pop, swipe, click, whoosh) gets a short matching sound at a low level.
- Music ducks 8 to 12 dB under speech. Cuts land on beats.
- Loudness: -14 LUFS social, -16 LUFS web. True peak below -1 dBTP.

## Captions
- Word-timed, 1 to 3 words highlighted at a time, as an overlay (`/captions-overlay`), never covering faces or key UI.

## Footage edits
- Cut silences over 0.35 s and filler words; keep natural breaths between sentences.
- Cut on action or on a word start; add 2 to 4 frame audio crossfades to avoid pops.
- Punch-in 105 to 115% on emphasis, never more than 130%.

## Final review (answer yes to all)
- Does the first frame make someone stop?
- Can a viewer on mute follow it?
- Is each scene on screen long enough to read, short enough to stay fresh?
- Any frame with clipped text, empty space, flash, or a pop in audio?
- Does the ending tell the viewer exactly what to do?

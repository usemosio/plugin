# Social content: regular posts that get watched to the end

Everyday content for Reels, TikTok, Shorts and WhatsApp Status: tips, behind the scenes, before/after, a series of posts, trends. 9:16 by default; the length comes from the recipe's tempo. Use this when planning the storyboard (`../brief.md`) and when judging the preview (`../review.md`). Sizes, safe zones and technical rules come from `get_composition_guide`. In one line: every frame is a function of timeline time, and every second must earn the next.

## Seven ground rules

1. **Transform, don't cut.** Scenes change through a shape that morphs, a colour that floods, text revealed from behind a line, a zoom through an object. Hard cuts only on decisive moments (price lands, before/after).
2. **One background, one text colour, one accent.** One heading face and one body face (two families max).
3. **On-screen text carries the message.** Most people watch muted. Sound is Mosio's effects plus the user's own media: their voice, when they record one, is timed to the words on screen.
4. **The first second hooks** (`mosio/video/hooks.md`): frame 0 is already composed, something changes by 0.5 s (a glass drops in, a chat arrives, a button is pressed), the hook line reads by 1 s. Not a gradient with a centred title fading in.
5. **A new event every 2-4 s, but only one thing to read at a time.** Motion may be fast; meaning gets time.
6. **The end echoes the start.** The last frame reuses the opening object, line or shape in its changed state.
7. **Facts need a source.** Numbers, ratings, customer counts and claims only from the user. No number? No number.

## Pick the format

| Format            | Shape                                                                                     | Watch for                                                                                                                                                                  |
| ----------------- | ----------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Tips              | hook "3 cara ..." then one tip per screen, numbered ("1/3"), then recap or CTA            | 3 tips is strongest; each tip 7 words max                                                                                                                                  |
| Behind the scenes | process steps in order (dough, oven, packing), one step per scene                         | no photos? SVG shapes labelled "Ilustrasi"                                                                                                                                 |
| Before/after      | same framing both sides, a wipe or hard cut on the turn, then the result held             | only the user's own photos; never fake a result                                                                                                                            |
| Series            | same opening frame, colours and layout every episode; "Bagian 2/5" chip                   | one composition, swap only text per episode; each episode stands alone; end with "Besok: ..." only if the user plans it                                                    |
| Trend             | a text-led trend shape ("POV: ...", "Hal yang saya tahu setelah ...") in the brand's look | trend audio is added in the app after render, so never promise motion synced to that song; cut on a neutral 0.5 s grid (120 BPM) so most trend sounds can land on the cuts |
| WhatsApp Status   | contacts who already know the shop; one tap skips it                                      | hook works in 1 s; direct CTA "Balas status ini untuk pesan"; keep it short                                                                                                |

One video, one idea. If the point does not fit in one sentence, it is not ready. A second idea is a second video.

## Structure and time budget

| Part   | Job                                                      | Weight            |
| ------ | -------------------------------------------------------- | ----------------- |
| Hook   | open one question or promise, moving from frame one      | short             |
| Body   | 2-4 scenes, one idea each, the question stays open       | medium each       |
| Answer | close the hook's question: product, price, result        | the last body one |
| Ending | CTA, name, contact (a creator: handle, why follow), 2 s+ | long              |

- Usual roles: hook → fact → fact → payoff → cta. Tips use one `step` per tip; before/after uses `compare`.
- A longer video grows the body (more scenes), never the hook: the hook is short so the scroll stops before the viewer decides to move on.
- Never open with a lone logo, a greeting ("Halo kak"), or black for more than 0.3 s.

## Read points

Viewers watch once, at full speed. You know the video; they don't. For each scene list what they must catch, in order, with times:

```
Scene 2 (1.5-4.5)
  1.5-2.3  glass rises to centre (eye goes to centre)
  2.3-3.6  "Es Kopi Susu Gula Aren" reads
  3.6-4.5  accent on "Gula Aren", then transition
```

- One read point at a time. Split cause and effect; never stack them.
- Read time = find + understand + pause. Small, far, fast or faint things need longer. Text to be read holds still at least 1.2 s.
- Guide the eye first: nudge or light the spot just before an important read.
- Scene length follows its read points. Leave at least 0.8 s after the last one before the transition.

## Pacing

- New event every 2-4 s, at uneven gaps (2.4, then 3.1, then 2.6). Metronome rhythm bores.
- Rhythm comes from the timeline, not a song.
- The background is always slightly alive (1-3% slow zoom, drifting gradient or grid); text being read stays still.
- No meaningless pause longer than 1 s.

## Text density and look

- 7 words on screen max: one heading plus at most two short support lines, sizes from the guide. Lines that carry information (strikes, charts) at least 2 px.
- No full stop at the end of on-screen lines; ? and ! are fine. A small label (a series chip, a category) may be caps tracked 0.1-0.2 em, one per screen at most, never as decoration on every scene. Numbers in `tabular-nums`.
- Accent only on the most important thing in that second, about 10% of the screen or less. A second accent only for the opponent: old price, "sebelum", a mistake.
- Dark backgrounds are tinted black (`#0b0a08`, `#0b080b`), light ones paper (`#f4f2ee`, `#ece4d4`); derive from the brand with `color-mix()`. Flipping dark to light at the turn (problem to solution) is a cheap, strong rhythm tool.
- Glow only on the hero (product, number). Vignette with `radial-gradient`; no full-screen blur or `backdrop-filter`.

One look per video; borrow another for one scene at most:

| Content                           | Look                                             | Search for a look like            |
| --------------------------------- | ------------------------------------------------ | -------------------------------- |
| Slogan, announcement, tips        | alternating full colour, big bold type           | kinetic type, sale blast         |
| One product and price             | warm dark ground, glowing product centred        | one product, big price          |
| App, SaaS, digital service        | warm white canvas, black UI, one accent          | app launch                       |
| Facts, milestones, comparisons    | black, white, grey plus one colour, left-aligned | numbers, dashboard               |
| Home bakery, crafts, warm stories | paper colours, flat layers, 3-5 fixed colours    | menu board                       |

Transitions (colour flood, shape morph, line reveal, zoom through, iris, match cut, cut on motion): see `mosio/video-composition/craft/transitions.md`. Avoid crossfade as default, blur-ins on big text or whole scenes (a brief blur on a small element is fine, `craft/kinetic-type.md`) and 3D flips.

## Endings and loops

- The ending holds 2 s or more (guide rule). Echo the opener: the glass from second 0 stands beside "Pesan via WA"; the hook's question is answered with its own words.
- For a loop with no CTA (showcase content), make the last frame match the first: same position, colour, composition. Loops work best on short videos.

## Banned

Gradient-plus-centred-title openers; every element with the same fade; generic particles or bursts; shockwave rings; RGB split; camera shake; lens flares; neon glow (unless it is the theme); grid floors; flashing backgrounds; bouncy easing on UI; tech labels in all four corners; lines ending in a full stop; two important things appearing at once.

## Judge the preview

Judge it with `review.md`: its checklist, at most two inspection rounds, the three worst failures first. For social content, weigh three things hardest: the first-second hook, an event every few seconds, one consistent look. Then check: something changes by 0.5 s; one event per scene with no stacked read points; every scene change has a transition; the ending echoes the opener and holds 2 s.

More hook patterns and pattern interrupts: `hooks.md` in this skill.

## Adapted from

- [crawfordxx/xiaoma-studio](https://github.com/crawfordxx/xiaoma-studio) (MIT, © xiaoma-studio contributors), commit `6f7b492`: `SKILL.md`, `references/aesthetics.md`, `references/storyboard.md`, `references/motion.md`, `templates/STORYBOARD.md`.

Changes by Mosio: translated from Chinese, condensed and adapted to Mosio's composition rules (paused GSAP timeline, no audio pipeline, no CDN) for Indonesian brands and creators on Reels, TikTok, Shorts and WhatsApp Status. The render engine, CLIs, audio, music, voice, bilingual subtitles, image and video models, web and slide parts were dropped, and the 10 original archetypes were reduced to five looks mapped to Mosio styles; added the ending rule, WhatsApp Status, preview scoring and the social formats (tips, behind the scenes, before/after, series, trends). Full licence texts: `skills/licenses/` in the Mosio repo, or NOTICE.md beside this skill in the plugin.

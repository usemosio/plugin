---
name: review
description: "Check a Mosio video before the user sees it, or when they say something looks wrong: inspect_composition returns stills and measured findings (text outside its box, covered text, off-canvas, contrast, font fallback) with fix hints, then a checklist for whether the video is good, honest and works on mute. Chat uses inspect_composition and preview_composition; a terminal uses mosio check, inspect and stills. Use for cek videonya, teksnya kepotong, kok kurang bagus, review video."
license: "Proprietary; adapted parts are MIT or Apache-2.0, see NOTICE.md"
metadata:
  brand: Mosio
---

# Review a video

This is one step of the `video` skill's flow (workspace, goal, brand, material, type, brief, look (the recipe), storyboard, build, review, preview, render, post). Do this step, then offer the next one; never render before the user has seen a preview and agreed.

`review.md` beside this file is the checklist: read "How to look", "Never ship", "Truth", "Purpose on mute" and "Checklist every round". Where it says "the HTML" or "the code", read the scene files.

## Look

- **Chat (no shell):** `inspect_composition` with the `project_id` and `at`: a list of moments, with at least the middle of each scene (and 0, 0.5, 1 and 2 s for the hook). It returns a contact sheet (one still per moment plus the last frame, from the same engine as the render) and measured findings, each with a fix hint. It is free. For a video that exists, `get_project` first (its files with the user's Studio edits, and its `version`).
- **Terminal (shell):** `mosio check P` (0 errors and 0 warnings, or each warning kept with a written reason), `mosio inspect P` (add `--motion` for one-frame pops and jumps), and `mosio stills P --at ...` at the moments you pick; open the still files and look. A clean `inspect` is not the bar: for a recipe, tick every trait of the trait list (`LOOK.md`) in your own stills, side by side with the reference's. The CLI's `mosio-engine` skill (`references/checks.md`) has the codes and the fix loop.

## Then

1. **Judge** the stills with the checklist, as a stranger watching once, on a phone, on mute. Findings you meant (an effect that overflows on purpose) get `data-layout-allow-overflow` / `data-layout-allow-overlap` on that element in its scene.
2. **Fix and look again**, at most two rounds, one batch of fixes per round: chat `edit_composition` with `project_id`, `base_version` and `edits` (`path`, `find`, `replace`); terminal edit the scene files. Keep each text element's `data-mosio-id`.
3. **Preview:** chat `preview_composition` with the `project_id` so the user sees it; terminal `mosio render P --draft -o out/draft.mp4` when timing, motion or audio need a look.
4. Tell the user in two or three lines what you found and changed. Never render the final: the user presses "Buat video" in the preview card, or agrees in chat.

- Say a fact comes from the brand only after `get_brand` returned it. Never invent prices, discounts, numbers, contacts, addresses, hours, ratings or testimonials: ask, or leave them out.
- Never call Mosio an "AI video generator": the motion is written as code.

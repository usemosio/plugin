---
name: review
description: "Check a Mosio video before the user sees it, or when they say something looks wrong: check, inspect and stills return lint findings, stills and measured findings (text outside its box, covered text, off-canvas, contrast, font fallback) with fix hints, then a checklist for whether the video is good, honest and works on mute. Chat and terminal use the same tool names (chat adds project_id; until inspect exists on the server, chat uses inspect_composition). Also when the user left notes in Studio's Review mode: list_review_notes reads them, resolve_review_note marks each done. Use for cek videonya, teksnya kepotong, kok kurang bagus, review video, aku udah kasih catatan, cek catatan di Studio."
license: "Proprietary; adapted parts are MIT or Apache-2.0, see NOTICE.md"
metadata:
  brand: Mosio
---

# Review a video

This is one step of the `video` skill's flow (workspace, goal, Kit, material, type, brief, look (the recipe), storyboard, build, review, preview, render, post). Do this step, then offer the next one; never render before the user has seen a preview and agreed.

`review.md` beside this file is the checklist: read "How to look", "Never ship", "Truth", "Purpose on mute" and "Checklist every round". Where it says "the HTML" or "the code", read the scene files.

## The user's Studio notes

When the user says they left notes, comments or drawings on the video ("udah aku kasih catatan", "cek catatan di Studio", "lihat coretan aku"), start with `list_review_notes project_id`, not `list_notes` (that is the workspace Notes board, research ideas). Each note gives its time or time range, scene, text, who wrote it and its drawings as positions on the frame; a note with a frame capture comes with that image. No project id? `get_workspace_context` lists the videos: ask which one when it is not clear. For each open note: look at its frame (`inspect_composition project_id at=[its time]`), fix it as below, then `resolve_review_note project_id note_id reply="what changed"` (in the user's language), one note at a time; a note you will not change gets `status: "wont-fix"` with a reply saying why. Studio shows each one done. Tell the user which notes you closed.

## Look

- **Chat (no shell):** `get_project` first (the files as the user left them in Studio, and the `version`), then `check` with the `project_id`. Then look: `inspect` and `stills` with `project_id` and `at` when the server has them; until then `inspect_composition project_id at=[...]`. Use a list of moments: at least the middle of each scene (and 0, 0.5, 1 and 2 s for the hook). It returns a contact sheet (one still per moment plus the last frame, from the same engine as the render) and measured findings, each with a fix hint. It is free.
- **Terminal (shell):** `check` (0 errors and 0 warnings, or each warning kept with a written reason), `inspect` (`motion: true` for one-frame pops and jumps), and `stills` with `at` at the moments you pick; open the images and look (the same tools as `mosio check P`, `mosio inspect P`, `mosio stills P --at ...`). A clean `inspect` is not the bar: for a recipe, tick every trait of the trait list (`LOOK.md`) in your own stills, side by side with the reference's. The CLI's `mosio-engine` skill (`references/checks.md`) has the codes and the fix loop.

## Then

0. **Kit, only when the video uses one:** chat `check_kit_consistency` (a terminal `mosio kit check`) says whether the scenes follow the Kit's colours, fonts and words; a scene that does not link `/shared/base.css` shows plain defaults. Fix what it lists. No Kit picked: skip this.
1. **Judge** the stills with the checklist, as a stranger watching once, on a phone, on mute. Findings you meant (an effect that overflows on purpose) get `data-layout-allow-overflow` / `data-layout-allow-overlap` on that element in its scene.
2. **Fix and look again**, at most two rounds, one batch of fixes per round: `read_file`, then one `edit_file` per change (exact unique `old_text`; chat passes the `version` you read as `base_version`, a terminal the `tree` as `base_tree`), and `check` after every edit. Keep each text element's `data-mosio-id`.
3. **Preview:** chat `preview_composition project_id` (facts and the Studio link) so the user sees it; terminal `stills`, and `render` as a draft when timing, motion or audio need a look.
4. Tell the user in two or three lines what you found and changed. Never render the final: the user presses "Buat video" in the preview card, or agrees in chat.

- Say a fact comes from the Kit only after `get_kit` returned it. Never invent prices, discounts, numbers, contacts, addresses, hours, ratings or testimonials: ask, or leave them out.
- Never call Mosio an "AI video generator": the motion is written as code.

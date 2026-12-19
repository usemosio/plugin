---
name: storyboard
description: "Turn a brief into a content storyboard of 3-6 beats (role, on-screen text, key word, data, subject, weight), show it for free (preview_storyboard in chat, a table in a terminal) so the user approves the content, then map the beats onto the chosen recipe's plan roles before any scene is written. Also for editing beats or switching the recipe while keeping the facts. Use for bikin storyboard, alur video, scene per scene, ganti recipe."
license: "Proprietary; adapted parts are MIT or Apache-2.0, see NOTICE.md"
metadata:
  brand: Mosio
---

# Content storyboard

This is one step of the `video` skill's flow (workspace, goal, Kit, material, type, brief, look (the recipe), storyboard, build, review, preview, render, post). Do this step, then offer the next one; never render before the user has seen a preview and agreed.

`brief.md` beside this file is the reference: read "Storyboard in two layers", "Show it and pick a recipe", "Layer 2, the recipe plan" and "Revisions". Where it says `data-duration` or one HTML file, read it as: the sum of the scene durations in `mosio.json`, and one scene file per beat or group of beats.

1. **The Kit, before writing a beat (opt-in)**: a video uses a Kit only when the user or you pick one (`list_kits`; offer the `suggested: true` one, never apply it silently; with Kits in the workspace and no word from the user, ask once). For a chosen Kit, `get_kit`. None picked, or a story, a lesson or a creator's post: go on without one, in the recipe's own look. Only what `get_kit` returns is the Kit; the examples in `brief.md` are illustrations.
2. **No brief yet?** Take the facts the user gave; ask only what is missing, in one batch of at most 5 questions. With enough to go on, write the brief in a few lines and continue.
3. **Write layer 1**, the content: 3-6 beats, each with a role (hook, problem, fact, step, compare, number, proof, offer, cta, payoff), the on-screen text in quotes (at most 7 words), the key word, the data it uses, the subject and a weight (short, medium, long). No motion words and no seconds.
4. **Show it** and get approval.
   - **Chat (no shell):** `preview_storyboard` with the beats and, in `recipes`, the chosen concept's recipe, or for a quick sale 1-3 recipes from `list_recipes` with the same kind of subject. No look chosen yet: leave `recipes` out and pass `goal` and `ratio`, and the server recommends three. Ask "Isinya sudah pas? Mau tampilan yang mana?" and wait.
   - **Terminal (shell):** show the beats as a table in the reply (the CLI's `mosio-brief` skill has the same steps and checks, `references/storyboard.md`), ask the same question, and wait.
5. **Map the beats onto the recipe's plan** (layer 2) once the look is picked and read (the `recipe` skill). Each beat takes the technique the plan gives its role and its weight becomes seconds; if the plan has a role your beats lack (or the reverse), merge or cut a beat rather than invent content. One beat = one scene. Write the mapping down: beat, role, scene file name, planned length.
6. **Revise** the way "Revisions" says: a content edit changes only those beats and shows again.
   **A recipe change** (now, or after approval): read the new recipe as a style guide (chat: `get_composition_guide recipe=...`; terminal, CLI only: `registry_get` or `mosio add` plus `mosio stills`) and compare its plan's kind of subject with the old one. Same kind: keep every beat, text and fact, redo only the mapping, no new content approval. Another kind (one product to an illustrated world, a conversation, characters): keep every fact and approved line, re-fit only the subjects and weights, show which beats changed, and ask once. A video already edited in Studio: say first that the scenes you rewrite replace those edits (they stay in Studio's versions list, terminal `history`; put the old text back with `edit_composition`, terminal `edit_file`).
7. **Next**, after approval and a recipe pick: the `composition` skill.

- Say a fact comes from the Kit only after `get_kit` returned it. Never invent prices, discounts, numbers, contacts, addresses, hours, ratings or testimonials: ask, or leave them out. What the user says in this conversation wins over the Kit; note the difference in one line.
- Never call Mosio an "AI video generator": the motion is written as code.

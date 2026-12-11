---
name: composition
description: "Write a video as a Mosio project: mosio.json plus one HTML scene file per scene, each with its own paused GSAP timeline, in the brand's colours and fonts and the chosen recipe's look. Chat agents create it with edit_composition files=[...] and change it with edits; terminal agents build it locally with the mosio CLI. Use for any custom motion video after the brief and storyboard are approved, to change an existing video, or when the user shares HTML to turn into a video."
license: Proprietary
metadata:
  brand: Mosio
---

# Mosio video composition

This is one step of the `video` skill's flow (workspace, goal, brand, material, type, brief, look (the recipe), storyboard, build, review, preview, render, post). Do this step, then offer the next one; never render before the user has seen a preview and agreed.

A video is `mosio.json` (width, height, frame rate, the ordered scene list, declared assets) plus one HTML file per scene under `scenes/` (optional shared CSS and JS under `shared/`). Each scene is its own page with its own paused GSAP timeline, so one scene can be changed without touching the rest. The looks you build from are **recipes**; read one as a style guide, never copy its example (the `recipe` skill).

## Before writing

1. The `video` flow first: goal, brand (`list_brands`, `get_brand`), type, brief, look, and the storyboard mapped onto the recipe's plan (the `storyboard` skill), approved by the user.
2. The rules. Do not work from memory of an earlier version.
   - **Chat (no shell):** `get_composition_guide` with the `brand_id` and the chosen `recipe`. It returns the project rules (the `mosio.json` fields, scene files, determinism, assets and fonts, sizes and safe zones, sound kit), the recipe's art direction and plan, and the brand tokens. The rules in it win over anything you remember. Calling it again in the same conversation, pass `rules: false`.
   - **Terminal (shell):** the CLI's `mosio-engine` skill (`mosio mcp install` installs it): follow its workflow and hard rules. State only the essentials from it: scenes are paused GSAP timelines registered with `__mosio.timeline(tl)`; no wall clock, `repeat: -1` or network; every file declared in `mosio.json`; every text element has a `data-mosio-id`; stay on the frame grid.

## Build, Chat (no shell)

1. **Create** the project once: `edit_composition` with **no `project_id`** and `files: [{path, content}, ...]`. The files must contain `mosio.json` and every scene file it names (plus the shared files they use). Optional `title` and `brand_id`. It is checked like any edit and returns `project_id` and `version`. Do not send `start: {recipe}`: it is refused, because a recipe is a style guide and not a starting file.
2. **Change** it with the `project_id` and `base_version` (the `version` the last edit returned): `edits: [{path, find, replace}]` (each `find` copied exactly and unique within that file), or `files` to replace or add whole files (a new scene is a new file plus its line in `mosio.json`). Never send all the files again for a small change: output is the slow, costly part. A `Saved` answer is the new version; build on it without reading the source back (`get_project` only after the user or Studio changed it, or when an edit is refused as stale).
3. **Look** before the user does (the `review` skill), then **preview**: `preview_composition` with the `project_id` (free, instant; no `html` argument). If it is rejected, read `details` (lint code, message, fix), fix, send again. A full preview (`render_composition` with `quality: "draft"`) costs credits like a render; offer it only when footage or a voice-over must be checked in sync, or the client shows no card, and say the cost first. A draft is never for posting.
4. The user watches the preview and presses "Buat video" themselves (credits equal the duration), or "Buka di Studio". In apps without cards, call `render_composition` (`final`, same `project_id`) only after the user agrees, then `get_status`, and share the link and `project_url`. Save the `project_id` in the production plan. A finished video with `flashes` flashes too fast in those seconds (a seizure risk): say so in one line and offer to fix it (full-frame colour flips at least 0.33 s apart, no red flash).

## Build, Terminal (shell)

Work in a project folder (start the agent inside it, not in `~`), following `mosio-engine`:

```sh
mosio init P --width 1080 --height 1920     # a valid project with one starter scene
# write mosio.json fields, shared/ tokens, scenes/*.html in the recipe's look
mosio check P                                # 0 errors, 0 warnings, or each kept with a reason
mosio inspect P ; mosio stills P --at ...    # look at the stills
mosio render P --draft -o out/draft.mp4      # whole-video check while iterating
mosio render P -o out/final.mp4              # the final, once, never with --quality
```

The render runs on the user's own machine. Run `mosio commit P -m "<what changed>" --prompt "<the user's request>"` before a large change. Take footage, captions and sound from the CLI's `mosio-media` skill. Ask the user before the final render, as in chat.

## Always

- One paused GSAP timeline per scene, nothing that reads the clock, randomness, CSS animations or the network; audio, video and fonts only as files declared in `mosio.json`, at the paths the guide lists (the user's own media at the paths `list_media` gives).
- Frame 0 shows the subject or its ground; the ending holds at least 2 s; scene changes are hard cuts by default, a soft transition only where the story changes.
- Every size renders separately and spends credits equal to its duration; offer before making several.
- A change to an existing video is a new version of the same video: `get_project`, then `edit_composition` with `project_id`, `base_version` and `edits`, keeping each text element's `data-mosio-id`.
- Never invent prices, numbers, contacts or testimonials; label illustrations "Contoh" or "Ilustrasi". A reference video the user shared is never placed in the project, and nothing of it is copied but its structure, rhythm and kinds of motion. Never call Mosio an "AI video generator".

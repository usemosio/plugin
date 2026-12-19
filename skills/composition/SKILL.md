---
name: composition
description: "Write a video as a Mosio project: mosio.json plus one HTML scene file per scene, each with its own paused GSAP timeline, in the chosen Kit's colours and fonts (when a Kit is used) and the chosen recipe's look. Agents use the Mosio tools edit_composition (every change in chat; each save runs the check), get_project, list_files, read_file, inspect_composition, preview_composition, render_composition and get_status; a project_id names the video. A terminal's local mosio mcp also has write_file, edit_file and check. Use for any custom motion video after the brief and storyboard are approved, to change an existing video, or when the user shares HTML to turn into a video."
license: Proprietary
metadata:
  brand: Mosio
---

# Mosio video composition

This is one step of the `video` skill's flow (workspace, goal, Kit, material, type, brief, look (the recipe), storyboard, build, review, preview, render, post). Do this step, then offer the next one; never render before the user has seen a preview and agreed.

A video is `mosio.json` (width, height, frame rate, the ordered scene list, declared assets) plus one HTML file per scene under `scenes/` (optional shared CSS and JS under `shared/`). Each scene is its own page with its own paused GSAP timeline, so one scene can be changed without touching the rest. The looks you build from are **recipes**; read one as a style guide, never copy its example (the `recipe` skill).

## Before writing

1. The `video` flow first: goal, Kit (`list_kits`, `get_kit`; opt-in), type, brief, look, and the storyboard mapped onto the recipe's plan (the `storyboard` skill), approved by the user.
2. The rules. Do not work from memory of an earlier version.
   - **Chat (no shell):** `get_composition_guide` with the chosen `recipe` and, only when a Kit is picked, the Kit's id (`brd_…`) as `brand_id` (reference only). Read the guide only; the example is looked at as stills, and code comes one snippet at a time (the `recipe` skill). It returns the project rules (the `mosio.json` fields, scene files, determinism, assets and fonts, sizes and safe zones, sound kit), the recipe's art direction and plan, and the Kit tokens (when a Kit is applied). The rules in it win over anything you remember. Calling it again in the same conversation, pass `rules: false`.
   - **Terminal (shell):** the CLI's `mosio-engine` skill (`mosio mcp install` installs it): follow its workflow and hard rules. State only the essentials from it: scenes are paused GSAP timelines registered with `__mosio.timeline(tl)`; no wall clock, `repeat: -1` or network; every file declared in `mosio.json`; every text element has a `data-mosio-id`; stay on the frame grid.
   - **A Kit, only when one was picked** (the `kit` skill; none picked means the recipe's own look): scenes get its colours and fonts as CSS variables by linking `/shared/base.css` (`<link rel="stylesheet" href="/shared/base.css">`) and using the variables instead of hard-coded values. Chat copies the Kit in with `apply_kit_to_project`; a terminal runs `mosio kit use <name|path> -p <project>`.

## Tools

These are the tools of the Mosio server (`https://mcp.mosio.me/mcp`). Each one that works on a video takes a **required `project_id`**. In chat, `edit_composition` is the one tool that changes a video.

| Step | Tool |
|---|---|
| Create | `edit_composition` with no `project_id`: `scenes`, `size`, `files` |
| Orient | `get_project` (manifest, scene list, `version`), `list_files` |
| Read | `read_file` |
| Change | `edit_composition` with `project_id`, `base_version` and `edits: [{path, find, replace}]` (any file, `mosio.json` too), or `files: [{path, content}]` for a new or rewritten file |
| Lint | every `edit_composition` save runs the check: `Saved`, or `Check failed` with the findings |
| Look | `inspect_composition project_id at=[...]` |
| Show | `preview_composition project_id` (facts and the Studio link) |
| Render | `render_composition project_id`, then `get_status` |
| History | Studio's versions list (every save is a revision) |

CLI only: a terminal's local `mosio mcp` server has `write_file`, `edit_file`, `check`, `history`, `diff`, `inspect`, `stills`, `render`, `job` and `rollback`. They are not tools of the server above.

## Build, Chat (no shell)

1. **Start or open the project.** A new video: `edit_composition` with no `project_id` (and no `html` or `start`), `scenes: [{id, seconds}]` (one scene per beat of the storyboard, in playing order), `size` (`9:16` or `16:9`) and `files`. The server writes `mosio.json`, `shared/base.css` (the Kit's tokens) and a stub `scenes/NN-id.html` per scene. `files` fills each stub with a whole scene file at exactly its path, each with its own paused GSAP timeline. Never hand-write `mosio.json`, and never write the whole video as one HTML or one scene called `main`. The answer gives the `project_id`. An existing HyperFrames video converts on its first `edit_composition`. If the call is refused because the Mosio format is not on for the workspace, say so in one sentence and follow the old connector behaviour (`get_composition_guide`, `edit_composition` with `html` or `start`).
2. **Orient:** `get_project` with the `project_id` (manifest, scene list, `version`), then `read_file` for every file you will change. Remember the `version` you read.
3. **Edit:** `edit_composition` with the `project_id`, the `version` you read as `base_version`, and `edits: [{path, find, replace}]`: each `find` copied exactly from that file and unique in it. The `version` each answer returns goes into the next call. A new scene is `files: [{path: "scenes/NN-id.html", content}]` plus an edit of `mosio.json` that registers it, in the same call. Keep each text element's `data-mosio-id`. Never rewrite a whole file for a small change.
4. **Every save runs the check.** A reply that starts `Check failed` lists the findings (code, message, `fix`): fix them with another `edit_composition` until it says `Saved`, or each remaining warning has a written reason. A stale `base_version` means the file changed (the user in Studio): `get_project` and `read_file` again.
5. **Look** (the `review` skill): `inspect_composition project_id at=[...]`. Then **preview**: `preview_composition project_id` returns the facts and the Studio link for the user to watch. It is free.
6. **Render only after the user agreed**: `render_composition project_id` (`final`), then `get_status`, and share the link and `project_url`. It spends credits equal to the duration. A full cloud preview (`quality: "draft"`) costs credits too; offer it only when footage or a voice-over must be checked in sync, and say the cost first. Save the `project_id` in the production plan. A finished video with `flashes` flashes too fast in those seconds (a seizure risk): say so in one line and offer to fix it.

## Build, Chat with a sandbox (optional)

Not the default. Whether a chat sandbox reaches npm or mosio.me depends on each user's settings (Claude.ai) or is absent (ChatGPT has no network). Default in chat: "Build, Chat (no shell)", editing on the server with the file tools. Use a sandbox only when `npm i -g @usemosio/cli@next` and `mosio setup` both succeed on the first try; if either fails, go back to the server path at once and do not retry.

1. Pull the project with `get_project` and `read_file`, write the files into a sandbox folder, then (CLI only) `mosio check`, `mosio stills` / `mosio inspect` and a draft `mosio render` there for timing.
2. Push every changed file back with `edit_composition` (`project_id`, `base_version`, `files` or `edits` with a `path`); its save runs the connector's check. The Mosio project, not the sandbox, is what the user keeps.
3. The MP4 from the sandbox is the user's to download. A video that must live in Mosio (posting, Studio, share link) is rendered there after the user agreed (`render_composition`), which spends credits.
4. Recipes: read the guide through the connector (`get_composition_guide recipe=...`, `get_registry_item`), as in the `recipe` skill. Do not fetch the example code.

## Build, Terminal (shell)

CLI only (these tool names are the local `mosio mcp` server's, not the connector's). Work in a project folder (start the agent inside it, not in `~`), following `mosio-engine`, with the local `mosio mcp` tools (the `mosio` CLI does the same: `mosio init`, `check`, `inspect`, `stills`, `render`).

1. `get_project`; in an empty folder `create_project` (`blank` or `title_cards`).
2. `read_file`, then `write_file` / `edit_file` per scene: one change per `edit_file`, exact unique `old_text`, `base_tree` (the `tree` from `get_project`) when you read the file earlier, and `message` / `prompt` so `history` says why.
3. **`check` after every edit**; fix findings; `ids` when markup was reused from a reference.
4. `inspect` and `stills` at the moments you pick; open the images and look. `plan` shows what a render would redo.
5. `render` as a draft while iterating (long renders return a `job_id`: `job`), the final once, never with a lowered quality. It runs on the user's own machine. Ask the user before the final render, as in chat.
6. `history`, `diff` and `rollback` to review or undo. Take footage, captions and sound from the CLI's `mosio-media` skill. Kits, notes, voices, media and cloud render come from the `mosio-cloud` server.

## Always

- One paused GSAP timeline per scene, nothing that reads the clock, randomness, CSS animations or the network; audio, video and fonts only as files declared in `mosio.json`, at the paths the guide lists (the user's own media at the paths `list_media` gives).
- A sound track in `mosio.json` is exactly `{"id", "src", "start_frame", "gain_db"}` (snake_case; `start_frame` and `gain_db` optional). No `frames`, `startFrame` or `volume`: the track plays to its file's end, loudness is `gain_db` (0 = as is). Its `src` must be a project file or media already attached to the project; attach a workspace upload first. Unknown fields fail the render with `E_MANIFEST`. Check after every change (chat: each `edit_composition` save does it; terminal: `check`), and never render before it passes.
- Frame 0 shows the subject or its ground; the ending holds at least 2 s.
- Between graphic scenes use a `mosio.json` `transitions` entry (`crossfade`, `wipe-left` or `push-left`, 8-15 frames) or exits drawn in the scenes. A hard cut only between footage shots or on a kinetic-type beat. A transition overlaps its two scenes, so add its frames to one of them to keep the total length.
- Never name a system font (Arial, Helvetica, Impact, Roboto, system-ui) for on-screen text: they are not installed in the renderer and fall back to DejaVu. Use the Kit's `var(--font-judul)` / `var(--font-isi)`, a bundled family from the guide's font table, or a Google Fonts link.
- Every size renders separately and spends credits equal to its duration; offer before making several.
- A change to an existing video is a new revision of the same video: `get_project`, `read_file`, then `edit_composition` with `project_id`, `base_version` and `edits` (terminal: `edit_file`, then `check`), keeping each text element's `data-mosio-id`.
- Never invent prices, numbers, contacts or testimonials; label illustrations "Contoh" or "Ilustrasi". A reference video the user shared is never placed in the project, and nothing of it is copied but its structure, rhythm and kinds of motion. Never call Mosio an "AI video generator".

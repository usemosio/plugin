---
name: composition
description: "Write a video as a Mosio project: mosio.json plus one HTML scene file per scene, each with its own paused GSAP timeline, in the chosen Kit's colours and fonts (when a Kit is used) and the chosen recipe's look. Chat and terminal agents use the same tools (get_project, read_file, write_file, edit_file, check, inspect, stills, render); chat adds a project_id. Use for any custom motion video after the brief and storyboard are approved, to change an existing video, or when the user shares HTML to turn into a video."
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

## Tools: one set for chat and terminal

The tool names are the CLI's `mosio mcp` names. In a terminal they act on the project folder. In chat (server `https://mcp.mosio.me/mcp`, workspace with the Mosio format on) they take an extra **required `project_id`**.

| Step | Tool (both paths) | Chat until it exists on the server |
|---|---|---|
| Orient | `get_project` (manifest, scene list, `version` in chat / `tree` in a terminal), `list_files` | |
| Read | `read_file` | |
| Write | `write_file` (new or replaced file), `edit_file` (`edits: [{old_text, new_text}]`) | |
| Lint | `check` | |
| Look | `inspect`, `stills` | `inspect_composition project_id at=[...]` |
| Show | terminal: `stills`; chat: `preview_composition project_id` (facts and the Studio link) | |
| Render | `render` (then `job`) | `render_composition project_id`, then `get_status` |
| Undo | `history`, `diff`, `rollback` | |

In chat the first server release has `get_project`, `list_files`, `read_file`, `write_file`, `edit_file`, `check`, `history` and `diff`; the others follow. If a tool is missing, use the right-hand column.

## Build, Chat (no shell)

1. **Start or open the project.** A new video is written as a Mosio project directly, one scene per beat: call `edit_composition` with `files` and no `project_id` (and no `html` or `start`): `mosio.json` (width, height, fps, `scenes: [{id, src, frames}]`, one scene per beat of the storyboard) plus `scenes/01-<id>.html`, `scenes/02-<id>.html`, and so on, each its own page with its own paused GSAP timeline. The answer gives the `project_id`; never write the whole video as one HTML or one scene called `main`. An existing HyperFrames video converts on its first `edit_composition`. If the call is refused because the Mosio format is not on for the workspace, say so in one sentence and follow the old connector behaviour (`get_composition_guide`, `edit_composition` with `html` or `start`).
2. **Orient:** `get_project` with the `project_id` (manifest, scene list, `version`), then `read_file` for every file you will change. Remember the `version` you read.
3. **Edit:** one change per `edit_file`, with an exact `old_text` that is unique in that file, the `version` you read as `base_version`, and the `version` each answer returns for the next call. A new scene is a new file (`write_file` under `scenes/`) plus its line in `mosio.json` (`edit_composition`). `write_file` and `edit_file` take only `.html`, `.css`, `.js` and `.mjs` under `scenes/`, `shared/` and `assets/`; change `mosio.json` (register a scene, durations) with `edit_composition`. Keep each text element's `data-mosio-id`. Never rewrite a whole file for a small change.
4. **`check` after every edit.** Fix each finding (code, message, `fix`), edit again, check again, until clean or each remaining warning has a written reason. A stale `base_version` means the file changed (the user in Studio): `read_file` again.
5. **Look** (the `review` skill): `inspect` / `stills` when the server has them, otherwise `inspect_composition project_id at=[...]`. Then **preview**: `preview_composition project_id` returns the facts and the Studio link for the user to watch. It is free.
6. **Render only after the user agreed**: `render` (until it exists: `render_composition project_id`, `final`), then `job` (`get_status`), and share the link and `project_url`. It spends credits equal to the duration. A full cloud preview (`quality: "draft"`) costs credits too; offer it only when footage or a voice-over must be checked in sync, and say the cost first. Save the `project_id` in the production plan. A finished video with `flashes` flashes too fast in those seconds (a seizure risk): say so in one line and offer to fix it.

## Build, Chat with a sandbox (optional)

Not the default. Whether a chat sandbox reaches npm or mosio.me depends on each user's settings (Claude.ai) or is absent (ChatGPT has no network). Default in chat: "Build, Chat (no shell)", editing on the server with the file tools. Use a sandbox only when `npm i -g @usemosio/cli@next` and `mosio setup` both succeed on the first try; if either fails, go back to the server path at once and do not retry.

1. Pull the project with `get_project` and `read_file`, write the files into a sandbox folder, then `mosio check`, `mosio stills` / `mosio inspect` and a draft `mosio render` there for timing.
2. Push every changed file back with `edit_file` / `write_file` (`project_id`, `base_version`; `mosio.json` through `edit_composition`), then the connector's `check`. The Mosio project, not the sandbox, is what the user keeps.
3. The MP4 from the sandbox is the user's to download. A video that must live in Mosio (posting, Studio, share link) is rendered there after the user agreed (`render_composition`), which spends credits.
4. Recipes: read the guide through the connector (`get_composition_guide recipe=...`, `get_registry_item`), as in the `recipe` skill. Do not fetch the example code.

## Build, Terminal (shell)

Work in a project folder (start the agent inside it, not in `~`), following `mosio-engine`, with the local `mosio mcp` tools (the `mosio` CLI does the same: `mosio init`, `check`, `inspect`, `stills`, `render`).

1. `get_project`; in an empty folder `create_project` (`blank` or `title_cards`).
2. `read_file`, then `write_file` / `edit_file` per scene: one change per `edit_file`, exact unique `old_text`, `base_tree` (the `tree` from `get_project`) when you read the file earlier, and `message` / `prompt` so `history` says why.
3. **`check` after every edit**; fix findings; `ids` when markup was reused from a reference.
4. `inspect` and `stills` at the moments you pick; open the images and look. `plan` shows what a render would redo.
5. `render` as a draft while iterating (long renders return a `job_id`: `job`), the final once, never with a lowered quality. It runs on the user's own machine. Ask the user before the final render, as in chat.
6. `history`, `diff` and `rollback` to review or undo. Take footage, captions and sound from the CLI's `mosio-media` skill. Kits, notes, voices, media and cloud render come from the `mosio-cloud` server.

## Always

- One paused GSAP timeline per scene, nothing that reads the clock, randomness, CSS animations or the network; audio, video and fonts only as files declared in `mosio.json`, at the paths the guide lists (the user's own media at the paths `list_media` gives).
- A sound track in `mosio.json` is exactly `{"id", "src", "start_frame", "gain_db"}` (snake_case; `start_frame` and `gain_db` optional). No `frames`, `startFrame` or `volume`: the track plays to its file's end, loudness is `gain_db` (0 = as is). Its `src` must be a project file or media already attached to the project; attach a workspace upload first. Unknown fields fail the render with `E_MANIFEST`. Run `check` after every `edit_composition`, and never render before it passes.
- Frame 0 shows the subject or its ground; the ending holds at least 2 s; scene changes are hard cuts by default, a soft transition only where the story changes.
- Every size renders separately and spends credits equal to its duration; offer before making several.
- A change to an existing video is a new revision of the same video: `get_project`, `read_file`, then `edit_file` (chat: with `project_id` and `base_version`), keeping each text element's `data-mosio-id`, and `check`.
- Never invent prices, numbers, contacts or testimonials; label illustrations "Contoh" or "Ilustrasi". A reference video the user shared is never placed in the project, and nothing of it is copied but its structure, rhythm and kinds of motion. Never call Mosio an "AI video generator".

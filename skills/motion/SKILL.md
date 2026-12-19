---
name: motion
description: "Motion craft and ready-made scenes for a Mosio video: Mosio's craft notes (motion, transitions, kinetic type, captions, camera, numbers, logo, sizes, sound effects, and for the user's own footage: cuts, reframing, zooms, subtitles, glow and glass text), and the Mosio registry of ready-made scenes (text effects, transitions, overlays, UI cards, charts, icons) found with search_registry and read with get_registry_item in chat, registry_search and registry_add in a terminal. A registry scene becomes a scene file of the project. Use when the user asks for a specific effect or livelier motion (efek teks, transisi, animasi lebih hidup, glow, efek keren). Cutting the user's own footage starts in the edit skill."
license: Proprietary
metadata:
  brand: Mosio
---

# Motion craft and registry scenes

Craft for the `composition` skill. Mosio's own rules (`get_composition_guide`, or the CLI's `mosio-engine` skill) win over anything here.

1. **Craft notes first.** Call `skill_library` yourself (no path returns the index) before writing motion; never tell the user a library is missing unless that call said so. `mosio/video-composition/craft/` has `motion.md` (easing, rhythm, stagger), `transitions.md`, `kinetic-type.md`, `captions.md` (word by word), `camera.md`, `numbers.md` (counters, charts), `logo.md` (end card), `sizes.md`, `sound.md` (the catalog is `mosio/video-composition/sfx.md`); for the user's footage `editing.md`, `reframe.md`, `zooms.md`, `subtitles.md`; and `text-effects.md`. In a terminal the CLI's `mosio-engine` references (`timeline.md`, `timing.md`, `camera.md`, `kit-primitives.md`) cover the same ground for scenes.
2. **Ready-made scenes.** `search_registry` with English keywords ("kinetic text", "wipe transition", "price tag", "bar chart"), then `get_registry_item` (`code=true` for the source). A registry scene is a finished HTML + GSAP scene: in the project it becomes **a scene file of its own** (`scenes/<name>.html` plus its line in `mosio.json` and any files it needs, declared there), never a tag inside another scene. Set its text, colours and numbers to this video's, and match its colours and type to the project's tokens: an item left at its demo colours next to your own scenes is the clearest sign of a pasted effect.
   - **Chat (no shell):** read the item with `get_registry_item` (`code=true`) and write it as a new scene file with `edit_composition` (`files: [{path: "scenes/NN-name.html", content}]` plus an edit of `mosio.json` that registers it, in one call; the save runs the check). When the server has `registry_add` for chat it does the same in one step.
   - **Terminal (shell):** `registry_search` (or `mosio search "<words>" --type scene`), `registry_show` (variables, licence), `registry_add` (or `mosio add <name> --to P --as s3 --duration 3s --var title="..."`), then `check` and `stills` on that scene. Fonts, `W_REGISTRY_*` warnings and licences are in the CLI's `references/registry.md`.
   - Use one when a beat needs a common, named effect or icons; build it yourself when the diagram is specific to this video or the look is the idea of the video.
3. **Third-party libraries** in the `skill_library` index (GSAP, kinetic typography, short-form, video editing and captions): follow the note on each. Many were written for other engines; take the idea, then write it as tweens on the scene's paused timeline. There is no internet media as footage (only the user's own uploads from `list_media`), no CDN, and no AI image or video generation.
4. Back to the `composition` skill: write it, check every change (chat: each `edit_composition` save; terminal: `check`), look, preview it.

The motion serves the message, so each rule protects the reading of it: the event lands on the beat's key word (the eye goes where things move); every beat moves into the next, a hard cut being a choice and not an accident; text to read holds at least 1.2 s; and the ending holds at least 2 s.

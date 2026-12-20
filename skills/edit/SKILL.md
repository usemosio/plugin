---
name: edit
description: "Edit the user's own footage with Mosio: get the clip in (an upload card in the chat when it is not in Mosio yet, e.g. just filmed on their phone), look at it (stills, scene cuts, silences), cut and trim it, tighten a talking head, reframe landscape to vertical, add zooms, subtitles and text over the footage, then preview. Use whenever the user mentions their own video, photo or recording: ini videonya, video dari HP, baru aku rekam, mau upload video, edit video aku, potong video, buang bagian yang diem, kasih subtitle, jadiin Reels dari video ini, zoom in pas ngomong."
license: Proprietary
metadata:
  brand: Mosio
---

# Edit the user's footage

This is one step of the `video` skill's flow (workspace, goal, Kit, material (Notes, research, Discover, references), type, brief, look (the recipe), storyboard, build, review, preview, render, post). Do this step, then offer the next one; never render before the user has seen a preview and agreed.

The type file is `types/footage-edit.md` in the `video` skill: read it first.

1. **Goal and Kit**, as in the `video` skill: what the edit is for and where it is posted, then the opt-in Kit step (`list_kits`; a Kit is used only when the user or you pick one, and `suggested: true` is only an offer).
2. **The clips.** `list_media` lists what is ready. Not there yet: `upload_media` shows the upload card in the chat, where the user picks the clips from their device (a public https link straight to a file: `import_media_url`; attachments passed as files: `import_media`; agents with a shell: `create_media_upload` then `complete_media_upload`), and wait until `list_media` lists them; never pretend to have footage.
3. **Look before planning.** `inspect_media` on every clip you might use: numbered stills with their times, hard cuts, silences, loudness, and what was said (an automatic transcript: phrases with times, and each word's start and end with `words`). Tell the user in one line per clip what you see and hear. You cannot watch or hear the clip: the words come from that transcript or from the user (a script, or an SRT from CapCut or YouTube; theirs wins); never invent them. The transcript can mishear names, prices and brand words: check those with the user before they go on screen. A file still being transcribed says so: inspect it again in a few minutes.
4. **Plan, then wait.** The edit plan in 4-8 plain sentences (shots by clip, frame and time; cuts; reframing; zooms; subtitles; music level; length) and at most one batch of questions. Wait for the user's OK. One exception: text behind a person on a clip and a stretch the user already named ("tulisan di belakang orang di detik 2-5") needs `make_cutout`, which takes 20-25 s per second of footage, so start it right away on that stretch and say it is being made, then plan while it runs.
5. **Build** the project (the `composition` skill): the clips are declared assets, and the cuts, reframing, zooms and subtitles are written in scene files, one scene per shot or run of shots, not in one big file or one scene called `main`. In chat, create the project with `edit_composition` (no `project_id`): `scenes: [{id, seconds}]` (one per shot or run of shots), `size` and `files` (whole scene files at the stub paths `scenes/NN-id.html`). The server scaffolds `mosio.json`; never hand-write it. Rules from `get_composition_guide` (chat) or the CLI's `mosio-engine` and `mosio-media` skills (terminal; `mosio-media` `references/footage.md`, `editing.md`, `captions.md`). Craft in `skill_library` `mosio/video-composition/craft/`: `editing.md` (clips, cuts, rhythm, sound), `reframe.md`, `zooms.md`, `subtitles.md`, `text-effects.md` (text behind a person: `make_cutout` on that stretch first). A recipe only styles the graphics layer (titles, end card): read it as a style guide (the `recipe` skill) and never copy its example.
6. **Check and look:** each `edit_composition` save runs the check in chat (a terminal runs `check`), then `inspect_composition project_id at=[...]` at every cut and the start of the longest subtitle, fix with `edit_composition` (terminal: `edit_file`), then preview (chat: `preview_composition project_id`). The user agrees before any render.

- Say a fact comes from the Kit only after `get_kit` returned it: `list_kits` gives names and one-line summaries, nothing else. Never claim "best seller", an audience, a price or a contact the Kit or the user did not give.
- Never invent prices, discounts, numbers, contacts, addresses, hours, ratings or testimonials: ask, or leave them out. What the user says in this conversation wins over the Kit; note the difference in one line.
- Never call Mosio an "AI video generator": the motion is written as code.
- The user left notes on the edit in Studio's Review mode ("udah aku kasih catatan")? `list_review_notes project_id` reads them (time, scene, text, drawings); fix each, then `resolve_review_note` with a short reply, so Studio shows it done. `list_notes` is the workspace Notes board, not these.
- On-screen quotes and subtitles are the speaker's words; never claim the footage shows something it does not.

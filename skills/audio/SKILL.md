---
name: audio
description: "Add a voice-over, a dialogue, music or custom sound effects to a video with the workspace's own Gemini or ElevenLabs key, and the free bundled sound library: script sized to the video, voice picked from samples, delivery tags, takes replaced instead of piled up, word times for captions, free music beds by mood, music mixed under speech. Use for voiceover, narasi, dubbing suara, dialog dua orang, musik latar, efek suara, ganti suara."
license: Proprietary
metadata:
  brand: Mosio
---

# Voice-over, music and sound

This is one step of the `video` skill's flow (workspace, goal, Kit, material (Notes, research, Discover, references), type, brief, look (the recipe), storyboard, build, review, preview, render, post). Do this step, then offer the next one; never render before the user has seen a preview and agreed.

A voice-over is spoken by the user's own Gemini or ElevenLabs account and billed there, not in credits; a wrong take costs them money and clutters their media. So the script is approved before it is spoken.

The voice tools are on only where the server has them enabled. No `create_voiceover` in this conversation: say so, and offer the user's own recording instead (read the approved script on the phone, then `upload_media`, or `import_media_url` for a public link to the file); never claim a voice-over was made. Sound effects from the bundled library work either way.

1. **Script first.** Write it in the voice of the chosen Kit (when one is used) and the video's language, sized to the video: about 12-15 characters a second, so a 20 s video holds about 240-300 characters. Longer and the speaker rushes or the video overruns. Write it as it is spoken: numbers and abbreviations spelled out ("dua puluh ribu", not "20rb"). Show it and wait for a yes.
2. **Voice.** `list_voices` shows a card where the user plays samples and picks one (the pick arrives as their next message); call it when they want to choose or describe a voice ("suara cewek yang ceria"). Gemini also has Indonesian and Javanese voices. No key: the result gives `settings_url`; send them there. Never ask for a key in the chat.
3. **Speak it.** `create_voiceover` with the script (and `project_id` when the video exists). Delivery, a few tags only, where a person would:
   - Gemini: `style` ("warm, upbeat, a little fast") and inline tags `<laugh>`, `<sigh>`, `<short pause>`, `<long pause>`; CAPITALS stress a word.
   - ElevenLabs `eleven_v3`: `[excited]`, `[whispers]`, `[laughs]`, `[sighs]`.
   - A conversation (seller and customer, two hosts, a chat story): `lines`, one item per turn with its `speaker` and `voice`. Gemini speaks two speakers; ElevenLabs up to ten (2,000 characters in all).
4. **Another take:** call `create_voiceover` again with the earlier one as `replaces`, so takes do not pile up in the user's media.
5. **Sync.** Once `list_media` lists the file, put it in the project as the guide says: add it to `mosio.json` `audio` as an entry `{id, src, start_frame, gain_db}` (`src` is the file's `path`); no other fields. A voice-over that runs across scenes is one entry, not one per scene. Size each scene's `seconds` from the voice's timing. `inspect_media` with `words` gives each word's start and end (at once for ElevenLabs, a few minutes later for Gemini); land each beat's motion and caption on its spoken word. The recording sets the video's length.
6. **Music and sound effects.** Free, no key: the bundled library (`get_composition_guide` sound kit, `skill_library` `mosio/video-composition/sfx.md`) has the whooshes, pops and clicks, and music beds by mood (upbeat, corporate, chill, lofi, cinematic, epic, playful, emotional, tech, hype; 75 s each, CC0, no credit needed): `skill_library` with a `query` such as `upbeat` lists them, and one plays from the video's first frame as `assets/sfx/bed-<mood>-<name>.flac`. Custom ones need an ElevenLabs key: `create_sound` with `kind: "music"` (an English prompt: genre, mood, instruments, tempo; instrumental; as long as the video) or `"sound_effect"` (one sound, up to 30 s). Music is a `mosio.json` `audio` entry `{id, src, start_frame, gain_db}` too. Nothing lowers music under a voice automatically: set a bed's `gain_db` to -18 under speech so every word stays clear on a phone speaker, -8 when nothing is spoken.
7. Save the script and cues in the production plan (`save_production_plan`), then back to the `composition` skill and a preview before any render.

**Terminal (shell):** the voice, music and sound tools above work the same through the `mosio-cloud` tools that `mosio mcp install` adds. For footage, captions, ffmpeg work, a recording of the user's own voice and mixing, the CLI's `mosio-media` skill (`references/voice.md`, `audio.md`, `captions.md`) is the reference; audio files are declared in `mosio.json` like every other asset.

- Never clone or imitate a real person's voice the user has no right to use.
- Most viewers watch on mute: every spoken word still appears on screen.

- Say a fact comes from the Kit only after `get_kit` returned it: `list_kits` gives names and one-line summaries, nothing else. Never claim "best seller", an audience, a price or a contact the Kit or the user did not give.
- Never invent prices, discounts, numbers, contacts, addresses, hours, ratings or testimonials: ask, or leave them out. What the user says in this conversation wins over the Kit; note the difference in one line.
- Never call Mosio an "AI video generator": the motion is written as code.

# Mosio plugin

Mosio turns a chat or a terminal session into a short motion video: promos, social content, explainers, ads and announcements as animated typography and motion graphics, vertical for Reels, TikTok and WhatsApp Status, or square, portrait and wide. Describe the video, approve the storyboard, check the preview, get an MP4.

The assistant directs. It picks a **recipe** (a look: art direction, a plan per beat, and an example kept only as a reference), writes down what makes that look, and writes its own scenes in it. A video is a Mosio project: `mosio.json` plus one HTML file per scene, each scene with its own paused GSAP timeline. Mosio checks, previews and renders it. Nothing here generates images or video with AI models: the motion is written as code. A voice-over is spoken with your workspace's own Gemini or ElevenLabs key when you ask for one.

## Two ways to use it

- **Chat (no shell)**: Claude.ai, ChatGPT. Only the Mosio connector (`https://mcp.mosio.me/mcp`) is needed. For a workspace with the Mosio format on, the assistant edits your Mosio project with a `project_id`: `get_project`, `list_files`, `read_file`, `edit_composition` (every change, `edits` with a `path` or whole `files`; each save runs the check), `inspect_composition`, `preview_composition`, `render_composition`, `get_status` and the registry tools. A new video is `edit_composition` with `scenes`, `size` and `files` (the server scaffolds `mosio.json`, `shared/base.css` and one stub scene per beat), so each beat is its own scene; the assistant edits the scenes from then on.
- **Chat with a sandbox** (Claude.ai with code execution): the assistant installs the `mosio` CLI in the chat's sandbox, builds and previews there for free, and saves every change back to your Mosio project through the connector. The sandbox's MP4 can be downloaded from the chat; a render in Mosio spends credits.
- **Terminal (shell)**: Claude Code, Codex, Cursor. Install the CLI (`npm i -g @usemosio/cli`, then `mosio setup` and `mosio doctor`) and run `mosio mcp install`: it wires the local `mosio mcp` server (`get_project`, `create_project`, `list_files`, `read_file`, `write_file`, `edit_file`, `ids`, `check`, `inspect`, `stills`, `plan`, `render`, `job`, `history`, `diff`, `rollback`, `registry_*`, `list_review_notes`, `get_review_note`, `reply_review_note`, `resolve_review_note`, `studio_focus`), the remote `mosio-cloud` server (Kits, notes, media, voice, social, discover, cloud render) and the CLI's `mosio-*` skills (`mosio-engine` and the others). The open-source CLI also keeps Kits locally (`mosio kit init`, `list`, `use`, `check`; no login), and `mosio kit push` and `pull` sync them with Mosio Cloud (login). The assistant builds the project in a folder and checks and renders it on your machine.

The skills are the same in both; each step says what to do on each path. Recipes are style guides in both: chat reads them with `get_composition_guide recipe=<id>`, a terminal with `mosio add`, `mosio stills` and a `LOOK.md`. The example is a reference and is never the video.

## The Mosio format is on for every workspace

Every workspace now uses the Mosio format (`mosio.json` plus scenes) in chat. A new video starts from the chat with `files` and no `project_id`; the server refuses a new single-HTML video. Older single-HTML videos still open and are converted on first edit.

## What's included

- The Mosio MCP server at `https://mcp.mosio.me/mcp`. You sign in with your Mosio account (OAuth).
- `video` (`/mosio:video`): the entry skill for any video, the whole flow from the goal to the post, the video types (`skills/video/types/`), hooks, platforms and a review checklist.
- One skill per step, each callable on its own: `brief`, `storyboard` (beats mapped onto the recipe's plan), `recipe` (choose a look and use it as a style guide), `kit` (use or edit a Kit: colours, fonts, voice, products; opt-in, `brand` stays as a deprecated alias), `composition` (write `mosio.json` and the scenes), `motion` (craft notes and ready-made registry scenes), `edit` (your own footage), `review` (stills and findings), `research` (Notes and cited research), `discover` (what already works, from the posts your Mosio browser extension saved), `audio` (voice-over, music and sound effects with your own key) and `publish` (posting and follow-up on your connected accounts).

The detailed rules, the recipes and the craft references are read from the Mosio server (`get_composition_guide`, `list_recipes`, `skill_library`, `search_registry`) or from the CLI's `mosio-engine` skill, so they are always current without a plugin update.

## Example prompts

- "Make a 15-second vertical promo for my bakery: new croissant, Rp 25.000, open 7am to 9pm."
- "Show me Mosio recipes for a product announcement."
- "Turn these three tips into a short explainer video, then show me a preview."
- "Use my coffee shop Kit for this video."

## Install

ChatGPT and Codex: install Mosio from the plugin directory, then sign in with your Mosio account. The package for OpenAI is `plugin.json` and `mcp.json` at the root of this repository (`scripts/build-openai-zip.sh` builds the ZIP); Claude reads `.claude-plugin/` and `.mcp.json`. The skills are shared.

Antigravity (Google's agent, App and `agy` CLI): `agy plugin install https://github.com/usemosio/plugin`, then open `/mcp`, pick mosio and choose Authenticate to sign in. Its manifest is `.antigravity-plugin/plugin.json` with `mcp_config.json` and `rules/mosio.md`. Gemini CLI (Code Assist Standard and Enterprise): `gemini extensions install https://github.com/usemosio/plugin`, then `/mcp auth mosio` (`gemini-extension.json`). Both bring the same skills.

Claude.ai: add it from the plugin directory (**Customize > Plugins**), then connect Mosio on the plugin's **Connectors** tab and sign in.

Claude Code:

```
/plugin marketplace add usemosio/plugin
/plugin install mosio@mosio
```

Then run `/mcp`, choose `mosio`, and sign in to Mosio. The plugin connects to the Mosio Cloud MCP server at `https://mcp.mosio.me/mcp` and needs a Mosio account. Or skip the plugin and install from the open-source CLI (https://github.com/usemosio/mosio): `npm i -g @usemosio/cli`, `mosio setup`, then `mosio mcp install` (it wires the local `mosio mcp` tools, `mosio-cloud` and the `mosio-*` skills). Start with `/mosio:video` or just ask for a video.

Claude.ai and ChatGPT: add the connector. Settings, Connectors, add a custom connector, URL `https://mcp.mosio.me/mcp`, and sign in. In ChatGPT, or any client without plugins, the skills are not loaded; the server's own guide (`get_composition_guide`) carries the rules.

## Documentation

Guides and the REST API reference: https://docs.mosio.me

## Data sent to Mosio

- The plugin itself runs nothing on your computer and reads no local files. It has no hooks, scripts or local servers. In the terminal path, the `mosio` CLI you install separately runs on your machine, and renders there.
- Claude calls the Mosio server only for the tools you use. It sends the tool arguments: the Kit id when you pick a Kit (sent as `brand_id`; a Kit is what Mosio used to call a Brand), a recipe id, on-screen text (for example a product name, a price, or a contact number you asked to show), the storyboard beats, the project files Claude wrote (`mosio.json` and the scene HTML), output size, and video and media ids. The rest of the conversation is not sent.
- Claude also reads from the Mosio server: the project rules, your Kit (when you pick one: name, colours, fonts, voice, products, contact), the recipe list with each recipe's guide and example, the craft library, the registry of ready-made scenes, and the list of photos, footage and sound in your workspace's media (file name, kind, dimensions and length). These are read-only.
- Topic research sends your question and optional context to Anthropic and its web search service, then returns cited findings for review.
- Saved production plans contain your brief, cited research supplied by the assistant, storyboard and audio cues. You can resume or delete them through the connector; saving is not approval to render or publish. Public social reference links can be imported for analysis; recipe creation sends the video to Meta in contributor mode (which permits training) and its analysis to Anthropic only with your explicit consent.
- When you ask what works on social media, Claude reads Discover: the posts your Mosio browser extension saved while you scrolled. To learn a post's look, Claude can keep its video as a reference in your workspace (`study_post`).
- When you ask, Claude reads your Kits and applies one to a project only when you or Claude pick it (Claude may offer the suggested Kit, never applies it on its own). When you ask, Claude saves a change to a Kit (name, voice, colours, fonts, contact, products and prices) or proposes it for you to approve in the dashboard (`update_kit`, `propose_kit_change`); every change is a revision you can read (`get_kit_history`). A new Kit is made in the dashboard (Aset > Kit), or by Claude with `create_brand` when you ask for one.
- Your own photos, footage and sound (only the files you choose) go from your device to your Mosio workspace's storage. Mosio prepares a copy of each file for video on its servers; the copy carries no metadata (location, device). When Claude looks at one of your files, Mosio returns its length, numbered stills, scene cuts, silences, loudness, and an automatic transcript of any speech made on Mosio's servers with whisper.cpp.
- When you ask for text behind a person, Claude asks Mosio to cut that person out of a few seconds of one of your videos (`make_cutout`); it creates no new imagery.
- Voice-overs, music and sound effects (only when you ask, and only when an owner or admin of your workspace saved a Google Gemini or ElevenLabs key in the Mosio dashboard): Claude sends the script, the chosen model and voice, or the sound prompt to Mosio, which sends them with that key to the provider; the provider bills your own account. Keys are never entered in the chat.
- Before showing you a preview, Claude can ask Mosio to inspect the project: Mosio opens it on its servers and returns still frames and layout findings. Inspections are free and deleted after a day.
- Posting to social media (only when you ask): captions, planned times and drafts are stored in your Mosio workspace. When a post is published or scheduled, the video or photos, the caption and the chosen accounts go from Mosio to the platforms you connected through Mosio's publishing partner. Accounts are connected in the Mosio dashboard, never in the chat.
- Sign-in uses OAuth. This repository holds no passwords or tokens.
- Videos are stored in your Mosio workspace. Download links expire after one hour.
- Previews and storyboards are free; rendering on Mosio's servers spends credits equal to the video's length. Claude never renders before you have seen the preview and asked for it.
- Privacy policy: https://mosio.me/en/privacy/
- Terms of service: https://mosio.me/en/terms/

## Credits

Parts of the `video`, `brief`, `storyboard` and `review` skills are adapted from these open-source skills: condensed and changed to fit Mosio's project format. Each file lists its sources and changes under "Adapted from", and `skills/*/NOTICE.md` carries the original licences.

- [charlie947/motion-graphics-skills](https://github.com/charlie947/motion-graphics-skills) (MIT, © Charlie Hills)
- [feicaiclub/video-spec-builder](https://github.com/feicaiclub/video-spec-builder) (MIT, © feicaiclub)
- [gloweaseco-leo/hyperdirector](https://github.com/gloweaseco-leo/hyperdirector) (Apache-2.0, © HyperDirector Contributors)
- [heygen-com/hyperframes](https://github.com/heygen-com/hyperframes) (Apache-2.0, © HeyGen and HyperFrames contributors)
- [alexgreensh/anidoodle](https://github.com/alexgreensh/anidoodle) (Apache-2.0, © Alex Greenshpun)
- [iart-ai/freelance-motion-skills](https://github.com/iart-ai/freelance-motion-skills) (MIT, © iart.ai)
- [Tejashmakwana/motionmaxxing](https://github.com/Tejashmakwana/motionmaxxing) (Apache-2.0, © Tejas Makwana)
- [echris6/motion-video-kit](https://github.com/echris6/motion-video-kit) (MIT, © echris6)
- [kylezantos/design-motion-principles](https://github.com/kylezantos/design-motion-principles) (MIT, © Kyle Zantos)
- [howseen-ai/claude-motion-design](https://github.com/howseen-ai/claude-motion-design) (MIT, © Howseen AI (Raphaël Aubry))
- [iart-ai/ad-video-skills](https://github.com/iart-ai/ad-video-skills) (MIT, © iart.ai)
- [AbubakrChan/product-launch-motion](https://github.com/AbubakrChan/product-launch-motion) (MIT, © Abubakr Chan)
- [iart-ai/ecommerce-video-skills](https://github.com/iart-ai/ecommerce-video-skills) (MIT, © iart.ai)
- [iart-ai/text-message-video-skills](https://github.com/iart-ai/text-message-video-skills) (MIT, © iart.ai)
- [browser-use/video-use](https://github.com/browser-use/video-use) (MIT, © Browser Use)
- [AgriciDaniel/claude-shorts](https://github.com/AgriciDaniel/claude-shorts) (MIT, © Daniel Agrici)
- [iart-ai/b-roll-skills](https://github.com/iart-ai/b-roll-skills) (MIT, © iart.ai)
- [kurbaitaev/ghost-editor](https://github.com/kurbaitaev/ghost-editor) (MIT, © kurbaitaev)
- [kmilo93sd/agent-video-editor](https://github.com/kmilo93sd/agent-video-editor) (MIT, © kmilo93sd)
- [crawfordxx/xiaoma-studio](https://github.com/crawfordxx/xiaoma-studio) (MIT, © xiaoma-studio contributors)

"HyperFrames", "HeyGen" and "GSAP" are trademarks of their owners and are named here only as sources.

## Bahasa Indonesia

Plugin ini menghubungkan Claude dengan Mosio untuk membuat video motion pendek bagi usaha, brand, kreator, dan pendidik: promo, konten, edukasi, iklan, dan pengumuman (vertikal, kotak, portrait, atau lebar). Video ditulis sebagai proyek Mosio (`mosio.json` plus satu file HTML per scene) dalam gaya sebuah recipe, lalu dicek, di-preview, dan di-render oleh Mosio. Bisa dipakai lewat chat (Claude.ai, ChatGPT, connector `https://mcp.mosio.me/mcp`) atau lewat terminal (Claude Code, Codex, dengan CLI `mosio` dan `mosio mcp install`); chat dan terminal memakai nama tool yang sama. Kebijakan privasi: https://mosio.me/en/privacy/ · Syarat layanan: https://mosio.me/en/terms/

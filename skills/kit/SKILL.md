---
name: kit
description: "Use a Mosio Kit in a video, only when the user or you pick one: the Kit is the document (kit.md) with a business's or creator's name, colours, fonts, voice and tone, do and don't, products, contact and seasonal variants, kept with revisions. Chat: list_kits, get_kit, apply_kit_to_project, set_project_kit_variant, check_kit_consistency, update_kit, propose_kit_change. Terminal: mosio kit init, list, use, check, push, pull. No Kit means the recipe's own look. Use for pakai kit aku, warna tokoku, ganti harga di kit, tambah produk, bikin kit baru, kit yang mana, brand kit, pakai brand aku."
license: Proprietary
metadata:
  brand: Mosio
---

# Kit

The Kit is what Mosio used to call the Brand (the old `brand` skill and the `*_brand` tools still answer, as deprecated aliases). This is one step of the `video` skill's flow (workspace, goal, Kit, material (Notes, research, Discover, references), type, brief, look (the recipe), storyboard, build, review, preview, render, post). Do this step, then offer the next one; never render before the user has seen a preview and agreed.

A Kit is a document (`kit.md`, format `mosio.kit@1`): name, colours, fonts, voice and tone, do and don't, products, contact and seasonal variants, with revisions.

## The rule: opt-in

- A video uses a Kit **only** when the user or you pick one. No Kit means the recipe's own look (plain defaults). Never apply a Kit on your own.
- `list_kits` marks at most one Kit `suggested: true`. You may **offer** it ("Pakai Kit <name>?"); never apply it silently.
- The workspace has Kits and the user has not said: **ask once**, with the suggested Kit as the first option and "tanpa Kit" as the last. Do not assume either way, and do not ask again in the same video.
- The user says no Kit, or the video is a story, a lesson or a creator's post that needs none: go on without one.

## Chat (MCP tools)

1. `list_kits`. One Kit: offer it, as above. Several: ask which one, unless the request already names it (a prompt from the dashboard carries the Kit's id, `brd_…`, as `brand_id`: that counts as picked). A video tool that answers `brand_required` lists the Kits in `details.brands`: ask the user, never pick one yourself.
2. `get_kit` for the picked Kit: business, voice (tone, how it addresses customers, words to avoid), colours, heading and body fonts, do and don't, contact, products with prices, seasonal variants, and the logo. What it sets is answered: never ask it again. What it lists as not set: ask when the video needs it, or choose freely when it does not (a colour, a font).
3. Pass the Kit's id (`brd_…`) as `brand_id` to every tool that makes the video: `preview_storyboard`, `get_composition_guide`, the preview, and the render (those tools still call the parameter `brand_id`). A new version of an existing video keeps that video's Kit.
4. Copy it into the Mosio project with `apply_kit_to_project` (a seasonal variant: `set_project_kit_variant`); drop it with `remove_kit_from_project` when the user changes their mind. `check_kit_consistency` says whether the scenes still follow the Kit: run it after big edits and fix what it lists.
5. In a composition the Kit wins over the recipe on colours, fonts, logo, words and motion feel (`get_composition_guide`, "Recipe and Kit"); the recipe wins on materials, type feel, camera and signature moves. Scenes get the Kit's colours and fonts through CSS variables by linking `/shared/base.css`: a scene that does not link it shows the plain defaults in Studio or the MP4 (check this first when Studio and the render disagree).
6. **For this video only**, the user's words win without touching the Kit: a promo price or a new number in the conversation is used and noted in one line.
7. **Changing the Kit itself**, only when the user asks for it ("ganti harga di kit", "tambah produk", "warna kit jadi merah"): read `get_kit`, then either `update_kit` (a direct save, when a person is saving it) or `propose_kit_change` (a suggestion a person approves in the dashboard; use it when you are not sure the user wants it saved straight away, or the tool says a suggestion is needed). Send only the fields that change (a products list replaces the whole list: send the full list with the change). Say in one line what changed and which of the two you used. `get_kit_history` shows the revisions. Unsure whether they mean this video or the Kit: ask.
8. **A new Kit** (another business, product line or creator channel): create it with `create_brand` (its name is old, but it makes a Kit at revision 1; `propose_kit_change` only changes a Kit that exists), or the user creates it in the dashboard (Aset > Kit). In a terminal: `mosio kit init <name>`, then `mosio kit push --kit <name>` to put it in the cloud. Use only the facts the user gave; never invent prices or contacts. A creator's channel needs only its name, handle, voice and colours. Never make a Kit a condition for a story, a lesson or a creator's post. The logo is uploaded in the dashboard, in Aset > Kit.

## Terminal (the `mosio kit` CLI)

The open-source CLI keeps Kits on the user's machine, no login: `~/.mosio/kits/<slug>/`.

- `mosio kit init [name] --template plain|bold|soft|elegant`: start a Kit from a template, then edit its `kit.md` with the user. `mosio kit list`, `mosio kit path <name>`.
- `mosio kit check`: validate the Kit (and, in a project, that the scenes follow it).
- `mosio kit use <name|path> -p <project>`: apply it to the project (a theme block in `shared/base.css`, the fonts in `assets/kit`). `mosio kit use --none -p <project>` drops it. `mosio kit apply` re-applies after the Kit changed.
- With a Mosio login (cloud): `mosio kit push`, `pull`, `diff`, `log`, `restore` sync a Kit with Mosio Cloud and its revisions. They are never needed for a local video.
- The same opt-in rule: run `mosio kit use` only when the user picked a Kit (ask once when `mosio kit list` or the cloud shows Kits and they have not said). Scenes must link `/shared/base.css` to get the colours and fonts.
- The remote `mosio-cloud` server adds the chat tools above (`list_kits`, `get_kit`, ...); use either route for reading a Kit, not both.

## Always

- Say a fact comes from the Kit only after `get_kit` (or the local `kit.md`) returned it: `list_kits` gives names and one-line summaries, nothing else. Never claim "best seller", an audience, a price or a contact the Kit or the user did not give.
- Never invent prices, discounts, numbers, contacts, addresses, hours, ratings or testimonials: ask, or leave them out. What the user says in this conversation wins over the Kit; note the difference in one line.
- Never call Mosio an "AI video generator": the motion is written as code.

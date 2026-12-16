---
name: brand
description: "Deprecated: the Mosio Brand is now called the Kit. This skill only points to the `kit` skill (list_kits, get_kit, apply_kit_to_project, mosio kit use). Use for pakai brand aku, brand yang mana, ganti harga di brand, bikin brand baru: follow the `kit` skill instead."
license: Proprietary
metadata:
  brand: Mosio
---

# Brand (deprecated, see `kit`)

Mosio's Brand is now called the **Kit**, for every workspace. Use the `kit` skill and follow it exactly: it covers the chat path (the Kit tools) and the terminal path (`mosio kit ...`) and the opt-in rule (a video uses a Kit only when the user or you pick one; `list_kits` may mark one `suggested: true`, which you may offer but never apply silently; no Kit means the recipe's own look).

- `list_brands`, `get_brand`, `create_brand` and `update_brand` still work as deprecated aliases. Do not use them: call `list_kits`, `get_kit`, `update_kit` or `propose_kit_change` instead. Keep `create_brand` only as a fallback for a new Kit when no other route works yet, and say so.
- Tools that still take a `brand_id` accept a Kit's id (`brd_…`).
- When the user says "brand" they mean their Kit: answer in terms of the Kit.

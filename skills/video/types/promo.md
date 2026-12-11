# Promo: sale, discount, strike-through price

A short spot that announces **one offer** and gets people to act now: the discount lands, the old price is struck, the new price drops in, the code and deadline read, the CTA closes. Not a feature ad (see `ad.md`) and not a testimonial. Run `../brief.md` first; technical rules come from `get_composition_guide`.

## Pick the look

| Need                                                         | Look to search for (`recommend_recipes`, `list_recipes`) |
| ------------------------------------------------------------ | -------------------------------------------------------- |
| One product with its price (and old price)                   | one product, big price                                   |
| Time-limited discount in percent, promo code, counting price | percent blast, ticker tape                               |

A recipe seldom ships a strike-through price or a code chip: write them into your scenes with the snippets below.

## Ask before you start

Everything comes from the user; guess nothing: original and promo price (or original price and percent) in Rupiah; the promo code exactly as written; the deadline (date and time, or the true condition: "selama stok ada" only if that is the rule); what is discounted and where to buy (WhatsApp, Shopee, Tokopedia, the shop). If percent and prices disagree (Rp100.000 to Rp70.000 called "diskon 50%"), ask which is right before writing anything.

## Beats

| Beat              | Job                                                 | Weight | In a short cut      |
| ----------------- | --------------------------------------------------- | ------ | ------------------- |
| Hook              | moment and shop name hit ("PROMO GAJIAN")           | short  | kept                |
| Discount          | big number lands ("40%")                            | medium | kept                |
| Strike price      | old price struck, new price drops                   | medium | kept                |
| Product           | one product visual                                  | medium | cut                 |
| Code and deadline | code chip and deadline, held still                  | short  | merged into the CTA |
| CTA               | "Belanja sekarang", shop, contact, held 2 s or more | long   | kept                |

The recipe's tempo turns these weights into seconds. When the recipe or a length the user fixed leaves little time, drop the rows marked cut or merged before squeezing any reading time.

- Usual roles: hook → offer → proof → number → cta. A sale with a strike-through price: hook → number → compare → offer → cta.
- One beat, one job. The hook never grows; longer cuts give each beat more breath. The discount number is the biggest thing on screen (Archivo Black or Bebas Neue).
- Frame by price: expensive items use percent ("40%" beats "Hemat Rp52.000"), cheap items use the amount ("Hemat Rp5.000" beats "22%").

**Two hard rules.** (1) The number is the message, so it must be right: compute percent from one data object and never type a price twice; a wrong price is worse than no video. (2) One offer per video: one discount, one code, one CTA. Two promos means two videos.

## Strike-through recipe

Strike first, then drop the new price. Both at once looks like a glitch.

```html
<div id="persen" class="persen">31%</div>
<span class="lama"><span id="awal">Rp129.000</span><i id="coret"></i></span>
<div class="topeng"><div id="promo">Rp129.000</div></div>
```

```css
.lama {
  position: relative;
  opacity: 0.55;
}
#coret {
  position: absolute;
  left: -4%;
  right: -4%;
  top: 52%;
  height: 8px;
  background: var(--aksen);
  transform-origin: left center;
}
.topeng {
  overflow: hidden;
}
#promo {
  font-variant-numeric: tabular-nums;
}
```

```js
const HARGA = { awal: 129000, promo: 89000 }; // from the user, the only place prices are typed
const rp = (n) => "Rp" + n.toLocaleString("id-ID");
document.getElementById("awal").textContent = rp(HARGA.awal);
document.getElementById("persen").textContent =
  Math.round((1 - HARGA.promo / HARGA.awal) * 100) + "%";
const el = document.getElementById("promo"),
  o = { v: HARGA.awal };
tl.fromTo("#coret", { scaleX: 0 }, { scaleX: 1, duration: 0.4, ease: "power2.out" }, 4.0)
  .fromTo("#promo", { yPercent: 110 }, { yPercent: 0, duration: 0.5, ease: "expo.out" }, 4.3)
  .to(
    o,
    {
      v: HARGA.promo,
      duration: 0.9,
      ease: "power3.out",
      onUpdate: () => {
        // Round to thousands while counting so digits do not flicker; exact value at the end.
        el.textContent = rp(o.v === HARGA.promo ? o.v : Math.round(o.v / 1000) * 1000);
      },
    },
    4.3,
  )
  .to("#promo", { scale: 1.1, duration: 0.15, yoyo: true, repeat: 1, ease: "power2.out" }, 5.2);
```

- `tl` is the guide's paused main timeline; the JS overwrites the placeholder text. The strike uses `scaleX`, not `width`; `transform-origin` in CSS is fine, an initial `transform` in CSS is not.
- The new price holds still at least 1.2 s after it lands. Rupiah format: `Rp89.000` (dot thousands, no space, no ",00").

## Promo code

- A chip: dashed accent border, slightly lighter fill, bold wide-tracked type (Space Grotesk 700 or a Google Fonts mono). Held still at least 2 s: a moving code cannot be read or screenshotted.
- Write it exactly as given. Urgent codes read stronger (illustrative: "GAJIAN25", "KILAT40"), but never replace the real one.

## Deadline: text, never a clock

People watch any time, even after the promo ends, so the deadline is text that stays true: "Berakhir Minggu, 23.59 WIB", "Hanya 12.12", "Sampai 31 Desember", "Hari ini saja" (only if the video is for that day).

- A sale look often has a static deadline block: "Berakhir" plus a chip such as "Minggu, 23.59 WIB", stamped in and then held. Replace the chip with the user's deadline and make the ribbon match (it reads "SAMPAI MINGGU"), or remove the block if there is none. Never add a countdown clock (no ticking hours, minutes, seconds). For countdown energy, use a "3, 2, 1, MULAI" count-in in the hook.
- Urgency must be real ("Stok tinggal 5" only if the user said so). Hold the deadline 2 s or more; never blink it.

## Motion: energetic, not chaotic

- One entrance ease for all beats (`back.out(1.6)` or `expo.out`) so the speed feels sure.
- One saving accent (bright red, yellow or green) on percent, strike line and button.
- Change beats with hard cuts or fast wipes. No floaty drift or parallax; the background lives quietly (grid drift, tape with a fixed `repeat`).
- Product: small `data:` image only (200,000 char limit), or the product name big with a simple SVG shape. No photos from the internet.

## One layout, many products

Build one scene set; per product change only the data: numbers in `HARGA`, marked text in the scene HTML (`<!-- GANTI per produk -->` on name, code, deadline). Layout, colours and timing stay.

- Check `HARGA.promo < HARGA.awal`, code not empty if used, deadline present; test the longest name and widest price (Rp1.250.000) inside the safe zone.
- Preview one product until it is right, then the rest. Each render costs credits equal to its length: state the total before making them all. Title each video with its product ("Promo Gajian: Sneakers Langkah Run").

## Before you send

- Prices exact in Rupiah from one source; strike first, price second. One offer, one code, one CTA; the discount is the biggest element.
- The deadline is text that is true whenever watched, held 2 s or more. Prices, code, deadline and contact come from the user or the brand.

More: `search_registry` for count-ups, ticker tapes, price tags and CTA buttons (English keywords), then `get_registry_item`. Counting rules: `mosio/video-composition/craft/numbers.md`.

## Menus, services, openings and announcements

The same one-message rule, without the price drop:

| Kind                                        | Look to search for | The one thing that must read                   |
| ------------------------------------------- | ----------------- | ---------------------------------------------- |
| Menu                                        | menu board         | each item and its price, from the user         |
| Service                                     | one product, big price | the service, a "mulai dari" price, the contact |
| Store or branch opening                     | kinetic type       | the date and a short address                   |
| Announcement (closed, new hours, new stock) | kinetic type       | what changes and from when                     |

- Dates, hours and addresses come only from the user. Write them the way customers read them ("Sabtu, 1 November", "Tutup 24-26 Desember").
- The fact holds still at least 2 s; the ending still carries the name and contact.

## Adapted from

- [iart-ai/ecommerce-video-skills](https://github.com/iart-ai/ecommerce-video-skills) (MIT, © iart.ai), commit `2bd0dd1`: `skills/promo-video/SKILL.md`, `skills/promo-video/references/promo-components.md`.

Changes by Mosio: translated, condensed and adapted to Mosio's composition rules (one paused GSAP timeline per scene, no audio pipeline, no CDN); Remotion code replaced by a GSAP recipe and prices by Rupiah. The real-time countdown, batch scripts and file validation were dropped and replaced by a text deadline, a per-product data block and previews; added Indonesian campaign examples. Full licence texts: `skills/licenses/` in the Mosio repo, or NOTICE.md beside this skill in the plugin.

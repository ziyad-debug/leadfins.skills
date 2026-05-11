# /ad-creation — Static Ad Creative Generator

End-to-end workflow for producing static ad creatives. Covers brand data extraction, ad angle selection, and AI image generation with the 6-zone vertical layout system. Optimized for real estate investment offerings (multifamily syndications, private placements) targeting accredited investors on Meta/Instagram, but works for any industry.

**Creative philosophy:** Use reference ads as INSPIRATION, never as templates to copy. Each ad should have a unique visual concept, fresh copy angle, and original composition. Study references for layout quality, color harmony, and premium feel — then create something new.

**Default layout (use unless user specifies otherwise):** The **Editorial Premium** pattern (see Step 5). Validated default for D100 investor-fund prospects: wordmark logo top, uppercase gold kicker, large serif headline with an *italic accent* phrase, a photorealistic 3D isometric property render OR a single symbolic object, principal caption, three stat columns with thin dividers, tiny disclaimer. **No CTA button** — these are brand/authority ads, not direct-response.

---

## How to invoke

```
/ad-creation [client name, URL, or details] — [number of ads] [any special instructions]
```

Examples:
- `/ad-creation https://example-fund.com/invest/ - 2 ads for a specific property`
- `/ad-creation Use the [client] folder — 5 ads, full funnel`
- `/ad-creation [client] — 3 ads targeting young adults, blue/orange brand`

---

## Workflow

### Step 1 — Load client context & deal data

**If a client folder exists** in `01-Projects/[client]/CLIENT.md`:
- Read it for brand colors, tone, logo, target audience, and key metrics

**If a URL is given:**
- Scrape the website for brand colors, property/product data, metrics, and source image URLs
- For real estate: extract IRR, equity multiple, cash-on-cash yield, units, purchase price, hold period, minimum investment, track record stats

**If a PDF or pitch deck is provided:**
- Extract all key metrics, deal thesis, and property details
- Save key findings for use in ad copy

**Always extract from the offering/brief:**
- Brand logo file or URL
- Primary colors (exact hex codes)
- Deal/product name and key stats
- Track record numbers
- Target audience profile

### Step 2 — Load the FAL API key

- Check `01-Projects/[client]/[project]/.env` first
- Fall back to workspace root `.env`
- If no key exists anywhere, stop and ask the user to provide it

### Step 3 — Collect source images

- Scrape the client website for direct image URLs (jpg/png/webp)
- If the user provides images in the chat, use those
- Prefer: property exteriors, interiors, aerials, hero images, lifestyle shots
- Download the brand logo if available

### Step 4 — Select ad angles and plan concepts

**One big idea per ad. Never more than 3 metrics. Never more than one visual element type.**

#### Angle library (real estate investment):

**Deal-Specific (warm audiences):**
| Angle | Headline Formula | Key Metric |
|---|---|---|
| Discount buy | "Bought at $X/Unit. Previously Capitalized at $Y/Unit." | Price gap |
| Exit value | "Your $100K Becomes $250K in 3 Years." | Equity multiple |
| Cash flow | "14% Cash-on-Cash Yield. Every Quarter." | Yield |
| Renovation ROI | "$6K Per Unit In. $150/Month More Out." | ROI on capex |
| Off-market | "This Deal Was Never Listed on the Market." | Sourcing edge |

**Track Record (cold audiences):**
| Angle | Headline Formula | Key Metric |
|---|---|---|
| Perfect record | "82 Exits. Zero Losses." | Track record |
| IRR benchmark | "32% Target IRR. What Does Your Portfolio Return?" | IRR vs alternatives |
| Capital deployed | "$10B+ Transaction History." | Scale |
| GP co-investment | "We Invest Alongside You in Every Deal." | Alignment |

**Comparison / Pattern Interrupt (cold audiences):**
| Angle | Headline Formula | Key Metric |
|---|---|---|
| HYSA comparison | "4% in Savings. Or 14% in Real Estate." | Yield gap |
| Market thesis | "TSMC Is Building $40B in Phoenix. We Bought 274 Units." | Market catalyst |
| Distressed window | "47 Sponsors Defaulted. We Had Zero Losses. Then Bought Their Asset." | Credibility + timing |

**Tax & Structure (high-income professionals):**
| Angle | Headline Formula | Key Metric |
|---|---|---|
| Year 1 write-off | "Invest $100K. Deduct $125K." | Tax offset |
| Passive income | "Passive Income. No Landlord Headaches." | Ease |

#### Angle selection framework:
- **Cold audience** → Track Record or Comparison angles
- **Warm audience** → Deal-Specific or Tax angles
- **Retargeting** → Urgency, Limited Allocation, Downside Protection

#### For non-real-estate clients:
Design angles covering: brand awareness (cold), social proof (consideration), product feature (mid-funnel), use-case (bottom-funnel), education (trust-building).

### Step 5 — Generate ads using the reference layout system

Use the fal.ai `nano-banana-pro` model (endpoint: `https://queue.fal.run/fal-ai/nano-banana-pro`). If you have source images to feed in, use the `/edit` variant and pass `image_urls`. For text-to-image (most editorial ads), use the base endpoint with no `image_urls`.

Every ad follows a strict vertical flow. The visual style is editorial, premium, and photorealistic — never flat or graphic-design-looking.

---

#### ⭐ PRIMARY LAYOUT — Editorial Premium

**Use this for 70%+ of investor-fund ads.** This replaces the older 6-zone "badge + CTA button" layout for accredited-investor prospects.

```
ZONE 1 — LOGO (top ~8%)
  Wordmark logo centered OR top-left. Described precisely in prompt (never "a logo").
  On light bg: logo recolored to brand dark (navy/forest/etc.).
  On dark bg: logo in cream/white.

ZONE 2 — KICKER (~5%)
  Small uppercase letter-spaced text in the accent color (gold #C9A84C typical).
  Format: "[CATEGORY] · [FUND/PROPERTY] · 506(c)"
  Example: "CAPITAL RETURNED · FUND 17 · 506(c)"

ZONE 3 — HEADLINE (~22%)
  Large bold serif (Newsreader, Garamond, DM Serif). 2–4 lines.
  ONE phrase in *italic* serif in the accent color for emphasis (NOT a different weight,
  NOT a different color block — italic serif in gold/accent).
  Example: "Thirty-Four Years. Every Investor *Made Whole*."
  Periods at end of sentences. Generous leading.

ZONE 4 — HERO VISUAL (~35%)
  ONE photorealistic element, centered. Strongly prefer:
    (a) 3D isometric architectural render of the property (terracotta-roof multifamily,
        brick mid-rise, garden-style complex — specify the asset class)
    (b) A single symbolic object (hourglass, brass scales, compass, vault, gold bars)
        on a moody surface with directional lighting
  Shallow realistic shadow. Studio or cinematic lighting. Never flat illustration.

ZONE 5 — CAPTION (~4%)
  Small italic text: "[Principal Name] · [Firm] · [Property/Fund] · 506(c)"
  On light bg: navy italic. On dark bg: cream italic.

ZONE 6 — STAT ROW (~15%)
  Exactly 3 stat columns, separated by thin vertical gold dividers (1px).
  Each column: LARGE bold serif number on top, tiny uppercase letter-spaced label below.
  Example:
    "$3.4B"        "14,648"        "24.98%"
    AUM            UNITS           HISTORICAL IRR

ZONE 7 — DISCLAIMER (~3%, very bottom)
  Tiny gray/muted text:
  "Accredited Investors Only. Past performance is not indicative of future results."

NO CTA button. NO "LEARN MORE" pill. The ad is an authority/brand piece — the call to
action lives in the outreach message or landing page it links to.
```

**Palette tokens (adapt to client brand, but keep this contrast structure):**
- Light variant: cream bg `#F5EFE3` + dark navy/forest text `#0F2E3F` + gold accent `#C9A84C`
- Dark variant: navy/forest bg `#0F2E3F` + cream text `#F5EFE3` + gold accent `#C9A84C`

**Rotate within a batch:** If generating 4+ ads, alternate light and dark backgrounds. Never run 4 ads with the same bg color.

**Prompt template — Editorial Premium (light variant):**

```
A premium 1080x1080 real-estate investment ad for [BRAND]. Cream background hex #F5EFE3.

Layout top-to-bottom:
(1) [EXACT LOGO DESCRIPTION — wordmark, any icon, in brand dark color] centered at top.
(2) Small uppercase letter-spaced gold hex #C9A84C kicker: "[CATEGORY] · [FUND] · 506(c)".
(3) Large bold [Newsreader/Garamond] serif headline in [BRAND DARK HEX], [N] lines, with
    one italic phrase in gold for accent: "[HEADLINE with *italic phrase*]". Generous leading.
(4) Centerpiece: [3D isometric render of [PROPERTY TYPE] | OR | symbolic object — specify].
    Studio lighting, soft shadow, ultra-crisp, photorealistic.
(5) Small italic caption in brand-dark: "[Principal] · [Firm] · [Location]".
(6) Three stat columns separated by thin gold vertical dividers:
    "[STAT 1] / [LABEL 1]"   "[STAT 2] / [LABEL 2]"   "[STAT 3] / [LABEL 3]".
    Numbers in large brand-dark serif, labels in tiny uppercase gray letter-spaced.
(7) Tiny bottom disclaimer: "Accredited Investors Only. Past performance is not indicative
    of future results."

Editorial magazine feel, lots of whitespace, premium financial-institution aesthetic.
NO stock-photo people. NO gradients. NO CTA button. Flat but with subtle paper texture.
```

**Prompt template — Editorial Premium (dark variant):**

```
A premium 1080x1080 real-estate investment ad for [BRAND]. Deep navy background hex [#0F2E3F or brand dark].

Layout: (1) [LOGO in cream] at top-left. (2) Optional small gold circular badge top-right
reading "[URGENCY LABEL]" in uppercase letter-spaced serif. (3) Large cream serif headline,
left-aligned, [N] lines, with italic gold accent phrase: "[HEADLINE]". (4) Right-side
centerpiece: [cinematic render of object/property with dramatic directional lighting,
warm rim light, film-grade color grading, subtle lens vignette, ultra-crisp]. (5) Small
italic cream caption: "[Principal] · [Firm] · [Fund] · 506(c)". (6) [OPTIONAL: horizontal
progress bar — thin gold-outlined rectangle filled to [X]%, label "[$XM COMMITTED / $YM TARGET]"].
(7) Three stat columns with thin gold dividers: [stats]. (8) Tiny disclaimer at bottom.

Editorial, cinematic, premium private-equity feel, lots of negative space, crisp typography.
NO stock-photo people. NO CTA button.
```

---

#### LEGACY LAYOUTS (use only if user explicitly requests 6-zone / badge / CTA style)

Every ad follows a strict vertical flow with 6 zones stacked top to bottom.

#### The 6-zone vertical flow (ALWAYS follow this order):

```
ZONE 1 — BRAND (top 8%)
  Logo centered. Small, elegant.

ZONE 2 — BADGE + CATEGORY (next 7%)
  "ACCREDITED INVESTORS ONLY" (spaced-out caps on light, outlined pill badge on dark)
  Optional category label below: "MULTIFAMILY INVESTMENT OPPORTUNITY" or "BUILT-IN EQUITY" etc.

ZONE 3 — HEADLINE (next 20%)
  2–3 lines. Very large bold serif. Short punchy sentences ending with periods.
  Optionally one metric word in accent color (blue on light, gold on dark) for emphasis.
  Solid background behind headline — NO visual elements behind or overlapping text.

ZONE 4 — HERO VISUAL (next 35%)
  ONE photorealistic element, centered, with natural shadows.
  See visual library below. Never flat icons or illustrations.

ZONE 5 — PROPERTY LABEL + METRICS (next 20%)
  Property label: "[Brand] | [Property]" centered, small.
  2–3 metric pairs side by side:
    Large bold number (e.g., "$10B+", "32%", "274")
    Small label below (e.g., "Transaction History", "Net IRR Target", "Units")

ZONE 6 — CTA + DISCLAIMER (bottom 10%)
  CTA button: rounded rectangle, bordered or filled, centered.
  Disclaimer: tiny gray italic text at very bottom edge.
```

#### Prompt template — LIGHT CREAM style (use for 60-70% of ads):

```
A high-quality 1080x1080 professional static ad on a solid warm cream background hex #F2EDE4.

Strict vertical layout, top to bottom:

TOP CENTER: Small elegant brand logo icon (building inside a circle) with "[BRAND_NAME]" text next to it in dark navy hex #1A2744.

Below logo: Small dark navy spaced-out uppercase text reading "ACCREDITED INVESTORS ONLY" in letter-spaced sans-serif.

[Optional: Below that: Small dark navy spaced uppercase text reading "[CATEGORY_LABEL]"]

CENTER-TOP: Very large bold dark navy hex #1A2744 serif headline:
"[LINE_1]" on line 1
"[LINE_2]" on line 2
[If one metric in headline should pop: render that word/number in bright blue hex #2563EB instead of navy]
The headline sits on the solid cream background with absolutely nothing behind it.

CENTER: [VISUAL_DESCRIPTION — see visual library]. Centered with natural soft shadows on the cream background. Photorealistic, studio-lit, premium feel.

Below visual: Small dark navy text reading "[BRAND] | [PROPERTY_NAME]" centered.

Below that: [2 or 3] metric pairs side by side. Each metric has a very large bold dark navy number on top (e.g., "$10B+", "14%", "Quarterly") with a small dark navy label below (e.g., "Transaction History", "Avg Cash Yield", "Distributions"). [Optionally one metric number in blue hex #2563EB for emphasis].

Below metrics: A dark navy hex #1A2744 rounded rectangle button with white text reading "[CTA_TEXT]" centered.

Very bottom edge: Tiny gray italic disclaimer text reading "Accredited Investors Only. This is not an offer to buy or sell securities. Past performance is not indicative of future results. See offering materials."
```

#### Prompt template — DARK FOREST GREEN style (use for 15-20% of ads):

```
A high-quality 1080x1080 professional static ad on a solid dark forest green background hex #2D3B2A.

Strict vertical layout, top to bottom:

TOP CENTER: Small elegant brand logo icon in cream white with "[BRAND_NAME]" text in cream white hex #F5F0E8.

Below logo: Small warm gold hex #C9A84C spaced-out uppercase text reading "ACCREDITED INVESTORS ONLY" in letter-spaced sans-serif.

[Optional: Below that: Small cream spaced uppercase text reading "[CATEGORY_LABEL]"]

CENTER-TOP: Very large bold cream white hex #F5F0E8 serif headline:
"[LINE_1]" on line 1
"[LINE_2]" on line 2
[If one metric in headline should pop: render that word/number in warm gold hex #C9A84C instead of cream]
The headline sits on the solid dark green background with absolutely nothing behind it.

CENTER: [VISUAL_DESCRIPTION — see visual library]. Centered on a dark surface. Dramatic moody lighting, photorealistic, premium feel. Subtle warm gold rim lighting on the object.

Below visual: Small cream text reading "[BRAND] | [PROPERTY_NAME]" centered.

Below that: [2 or 3] metric pairs side by side. Each metric has a very large bold cream/gold number on top with a small cream label below.

Below metrics: A warm gold hex #C9A84C bordered rounded rectangle button with cream text reading "[CTA_TEXT]" centered.

Very bottom edge: Tiny gray disclaimer text reading "For accredited investors only. Projections are not guarantees. See offering materials."
```

#### Prompt template — DARK TEAL style (use for 25-30% of ads):

```
A high-quality 1080x1080 professional static ad on a solid dark teal background hex #2A3B3D.

Strict vertical layout, top to bottom:

TOP LEFT-CENTER: Small elegant brand logo icon in white/cream with "[BRAND_NAME]" text in cream white hex #F5F0E8.
TOP RIGHT: A small cream white rounded rectangle outline badge (not filled) reading "ACCREDITED INVESTORS ONLY" in small cream text.

Below: Small warm gold hex #C9A84C spaced uppercase text reading "[CATEGORY_LABEL]" (e.g., "MULTIFAMILY INVESTMENT OPPORTUNITY").

CENTER-TOP: Very large bold cream white hex #F5F0E8 serif headline:
"[LINE_1]" on line 1
"[LINE_2]" on line 2
The headline sits on the solid dark teal background with absolutely nothing behind it.

CENTER-BOTTOM: [VISUAL_DESCRIPTION — see visual library]. Centered on a dark reflective surface. Dramatic moody lighting, photorealistic, premium feel. Subtle warm gold rim lighting on the object.

Below visual: [2 or 3] metric pairs side by side. Each metric has a very large bold cream/gold number on top with a small cream label below.

Below metrics: A warm gold hex #C9A84C bordered rounded rectangle button with cream text reading "[CTA_TEXT]" centered.

Very bottom edge: Tiny gray disclaimer text reading "For accredited investors only. Projections are not guarantees. See offering materials."
```

#### Visual element library (ONE per ad, always photorealistic):

| Visual | Prompt Description | Best For |
|---|---|---|
| Money stacks ascending | "Three ascending stacks of US $100 bills increasing in height left to right, photorealistic, soft studio shadows on cream background" | Cash flow / yield ads |
| 3D property miniature (dark) | "A detailed photorealistic 3D miniature architectural model of a luxury apartment complex with terracotta roofs, palm trees, pool, and landscaping, sitting on a dark polished surface with dramatic moody lighting and subtle gold rim light" | Discount buy / deal-specific ads |
| 3D property miniature (light) | "A detailed photorealistic 3D miniature architectural model of a luxury apartment complex with terracotta roofs, palm trees, and a pool, sitting on a stack of US $100 bills, soft studio lighting on cream background, natural shadows" | Built-in equity / value ads |
| Gold vault dial | "A premium photorealistic brass and gold combination lock vault dial, centered on cream background, soft studio lighting, metallic reflections, premium feel" | Track record / safety ads |
| Gold compass | "A vintage brass compass with leather case on dark teal background, dramatic side lighting, photorealistic" | Market thesis / direction ads |
| Gold shield | "A polished brass shield emblem on dark background, dramatic lighting, premium protective feel" | Downside protection ads |
| Gold hourglass | "An elegant brass hourglass with golden sand, centered, dramatic lighting, photorealistic" | Urgency / limited allocation ads |
| Before/after split | "Side-by-side photos: left labeled BEFORE showing dated kitchen, right labeled AFTER showing modern renovated kitchen with new appliances" | Renovation ROI ads |
| Vintage newspaper | "An old weathered newspaper laid flat on a dark surface, with a visible bold headline about the property, yellowed paper, photorealistic vintage newsprint texture, dramatic side lighting" | Market thesis / news-driven ads |
| Leather armchair + envelope | "A premium dark leather Chesterfield armchair with a sealed cream envelope resting on the seat, photorealistic, warm studio lighting, old-money aesthetic" | Passive income / distributions ads |
| Ascending gold bars | "Three ascending polished gold bars or blocks on a dark marble surface, increasing in height left to right, dramatic warm lighting, photorealistic metallic reflections" | NOI growth / appreciation ads |
| Golden egg in nest | "A single golden egg sitting in a natural bird's nest of twigs, centered, soft warm lighting, photorealistic, premium wealth feel" | Returns / nest egg / long-term value ads |
| Brass balance scale | "A polished brass balance scale with a miniature house model on one side and stacked gold coins on the other, centered, dramatic lighting, photorealistic" | Equity / valuation / comparison ads |
| Green mailbox overflowing | "A bright green classic American mailbox overflowing with sealed letters and envelopes, centered on cream background, soft studio lighting, photorealistic" | Distributions / mailbox money ads |
| Medieval castle tower | "A miniature medieval stone castle tower with gold turret details, sitting on a dark surface, dramatic moody lighting, photorealistic, fortress aesthetic" | Protection / safety / downside protection ads |
| Full-bleed aerial photo | "A full-bleed aerial photograph of the property complex with a semi-transparent dark overlay panel on the left or bottom third for text placement" | Property showcase / deal-specific ads |

#### Creative direction:
- **Never copy reference ads verbatim.** References are for studying layout quality, color harmony, typography weight, and premium feel. Always create original compositions.
- **Rotate visuals across a batch.** If generating 3+ ads, never repeat the same visual element. Pick from different categories.
- **Mix palettes.** Alternate between Light Cream, Dark Teal, Dark Forest Green, and Dark Navy across a batch for visual variety.
- **Surprise the viewer.** The best ads use unexpected visual metaphors — a golden egg for returns, a castle for protection, a newspaper for market thesis. Avoid the obvious.

#### Critical prompt rules:
1. **Always follow the 6-zone vertical flow** — logo → badge → headline → visual → metrics → CTA → disclaimer
2. **Never write font sizes as "pt"** — the AI renders them as literal text. Use "very large bold" or "dominant sized"
3. **Specify exact hex colors** — #F2EDE4 for cream, #1A2744 for navy, #2A3B3D for teal, #C9A84C for gold, #2563EB for accent blue
4. **Headline text sits on SOLID background only** — never let visuals overlap or appear behind headline text
5. **Name the property explicitly** — "Tides on McDowell" not "the property"
6. **Serif font for headlines** — the style is editorial premium, always bold serif (like DM Serif Display)
7. **Sans-serif for small text** — labels, badges, disclaimers use clean sans-serif
8. **Letter-spacing on badges/labels** — "ACCREDITED INVESTORS ONLY" is always spaced-out uppercase
9. **Periods at end of headline sentences** — "82 Exits. Zero Losses." not "82 Exits, Zero Losses"
10. **One accent color pop per ad** — optionally render ONE metric or word in blue (#2563EB on light) or gold (#C9A84C on dark) for emphasis
11. **Natural shadows under objects** — every visual element casts a soft realistic shadow, never floating
12. **Use reference images as INSPIRATION only** — study their layout quality, color harmony, typography weight, and premium feel, then create something original. Never copy a reference ad's exact composition, copy, or visual element.

### Step 6 — Submit to fal.ai queue

**Always write the request body to a temp JSON file first, then submit with `-d @file`.** Inline JSON on the shell breaks on escaped quotes in long prompts.

```bash
# 1. Write the body
cat > /tmp/ad-01.json <<'EOF'
{
  "prompt": "<full editorial prompt>",
  "image_urls": [],
  "num_images": 1,
  "output_format": "png",
  "aspect_ratio": "1:1"
}
EOF

# 2. Submit (text-to-image — base endpoint, no /edit)
curl -s -X POST "https://queue.fal.run/fal-ai/nano-banana-pro" \
  -H "Authorization: Key $FAL_KEY" \
  -H "Content-Type: application/json" \
  -d @/tmp/ad-01.json

# If feeding reference images, use /edit and populate image_urls:
#   "https://queue.fal.run/fal-ai/nano-banana-pro/edit"
```

**Parallelize a batch.** Submit all N jobs back-to-back in a single bash block, capture each `request_id`, then poll them together. Wall clock for 4 ads drops to ~30–60s.

**API rules:**
- Model is `nano-banana-pro` (NOT `nano-banana-2`)
- Base endpoint for text-to-image; `/edit` suffix only when passing `image_urls`
- Parameter is `image_urls` (array) — NOT `image_url`
- Use `aspect_ratio: "1:1"` — NOT `image_size` or pixel dimensions
- Submit to `queue.fal.run` — NOT `fal.run`

### Step 7 — Poll for completion

```bash
curl -s "https://queue.fal.run/fal-ai/nano-banana-pro/requests/$ID/status" \
  -H "Authorization: Key $FAL_KEY"
```

Parse with `grep -o '"status":"[^"]*"'` (not jq, not python — neither is installed on this machine).
Poll every 5 seconds.

### Step 8 — Fetch results and save locally

```bash
# Get image URL
curl -s "https://queue.fal.run/fal-ai/nano-banana-pro/requests/$ID" \
  -H "Authorization: Key $FAL_KEY" | grep -oE '"url":"[^"]+"' | head -1 | sed 's/"url":"//;s/"$//'

# Download
curl -sL -o "path/to/ad-01-concept.png" "$URL"
```

#### Output folders:

**D100 prospects** (what the /d100 pipeline expects):
```
02-Areas/d100-outreach/prospects/[prospect-slug]/deliverables/ad-creatives/
├── ad-01-[angle-name].png
├── ad-02-[angle-name].png
...
```
No date subfolder — the package/presentation step references these paths directly.

**Active clients** (retainer/project work):
```
01-Projects/[client]/[project]/ad-creatives/YYYY-MM-DD/
├── ad-01-[angle-name].png
...
```
Use today's date as subfolder so repeated runs don't overwrite previous batches.

### Step 9 — Report results

Tell the user:
- How many images generated and saved
- Local file path to the folder
- One-line summary per image (filename + angle + headline)
- Any failures and why

---

## Quality checklist (Editorial Premium — verify before delivering)

- [ ] Wordmark logo at top, recolored for bg contrast, described precisely in prompt (never "a logo")
- [ ] Uppercase gold kicker with dot separators (`·`) present
- [ ] Headline contains ONE italic serif accent phrase in the accent color
- [ ] Headline sits on solid bg with nothing behind the text
- [ ] Visual is ONE photorealistic element — 3D isometric property render OR symbolic object
- [ ] Principal/firm caption present, small italic
- [ ] Exactly 3 stat columns with thin gold vertical dividers
- [ ] Tiny disclaimer at bottom
- [ ] NO CTA button
- [ ] NO stock-photo people, NO gradients, NO flat-icon illustrations
- [ ] All metrics match the actual offering data
- [ ] Within a batch: bg colors alternate (at least one light + one dark)
- [ ] Real SVG logo downloaded to `assets/` when available; describe it precisely in prompts

---

## Notes & constraints

- Never hardcode API keys in any file other than `.env`
- Always use `grep` for JSON parsing on this machine
- If source images unavailable, ask the user to provide direct image URLs or use property photos from the website
- If no client specified, save to `00-Inbox/ad-creatives/YYYY-MM-DD/`
- This skill generates images only — no HTML gallery unless user asks
- When user provides reference ads, use them as INSPIRATION for quality and feel — never copy them directly. Create original compositions with fresh copy and unique visual concepts each time.

### Brand logo references

**Always hunt down the real SVG/PNG logo** before generating. Scrape the prospect's homepage, check framerusercontent.com or their CDN. Save to `[prospect-folder]/assets/` and inline it in landing pages / presentations (recolor fills per context). In prompts, describe the logo in detail — shape, letterforms, any icon, color — never just say "the logo."

Maintain a `[prospect-folder]/assets/LOGO-NOTES.md` per prospect with: source URL, file format, exact icon description in plain language, primary brand hex.

---

## Updating this skill

When the user says "update the ad-creation skill", modify this file at:
`.claude/commands/ad-creation.md`

Preserve the structure. Only change what the user specifies.

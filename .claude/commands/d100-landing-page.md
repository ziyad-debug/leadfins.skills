# /d100-landing-page — VSL Landing Page Generator

Build a high-converting VSL landing page for a D100 prospect, matching their branding and offering. Premium investment-firm aesthetic. Ready for Vercel deployment.

---

## How to invoke

```
/d100-landing-page [prospect name]
```

Examples:
- `/d100-landing-page Carpathian Capital`
- `/d100-landing-page AREY Group — focus on their Phoenix multifamily deal`

---

## Prerequisites

- PROSPECT.md must exist at `02-Areas/d100-outreach/prospects/[name]/PROSPECT.md`
- If not, run `/d100-research` first

---

## Workflow

### Step 1 — Load prospect data + check for references

Read PROSPECT.md for:
- Brand colors (extract from LOGO COLOR, not just website CSS — the logo's primary color is usually the true brand color)
- Logo URL
- Offering name, key metrics
- Principal/CEO name
- Track record stats
- Direct copy from their existing website (headlines, value props)
- Phone, email, contact info
- **Visual language brief** (REQUIRED — if not in PROSPECT.md, WebFetch the homepage now and record it): hero alignment (centered vs left), display typography (serif vs sans vs grotesk — NAME THE FAMILY), logo style (wordmark / monogram / combined), button/CTA style (bold filled vs subtle arrow vs ghost), section rhythm (does real site alternate dark/light?), imagery density (heavy photography vs minimal)

### Step 1.5 — Brand fidelity discipline (critical)

**Match the prospect's actual brand, not a generic "institutional" template and not the last prospect's aesthetic.** If the last prospect was serif+editorial (e.g. Fortius → Playfair) that does NOT mean the next prospect gets serif+editorial. Each firm's landing page must feel like a page from their own site. Examples:
- Fortius Capital (real site: editorial red + serif mountain imagery) → Playfair Display serif + red ✓
- Exline Capital (real site: institutional sans-serif + navy/gold + centered hero) → Inter sans-serif + navy/gold + centered hero ✓ (NOT Fraunces serif, which would feel foreign to their brand)
- Catalyst Equity (real site: bold sans display + red accent on navy) → Space Grotesk or Inter heavy weights + red accent ✓

If the prospect's site does not use a display serif, do not add one. If their hero is centered, center it. If their CTAs are subtle arrows, do not render big uppercase letter-spaced blocks.

**If the user provided a reference URL** (e.g., a v0 page they previously made):
- Fetch it
- Extract: exact copy, exact metrics, exact share class details, exact project names, brand color, fonts, layout structure
- Treat the reference as the source of truth for copy and structure

### Step 2 — Build the landing page

**Required structure (top to bottom, in this order):**

```
1. NAV
   Logo (left) + 3-4 nav links + primary CTA button (right, in brand color)

2. HERO — CENTERED
   Small pill badge ("Accredited Investors Only" or category)
   Big serif headline (italic emphasis on key phrase, brand color for the italic)
   Concise subheadline (1-2 sentences max — direct, no fluff)

3. VSL — DIRECTLY UNDER THE HEADLINE
   Dark rectangle (16:9 ratio) with play button overlay
   Inside: "Watch the Fund Overview" + duration meta + offering name
   Bottom-left corner: principal's name or company name
   NO BUTTONS BETWEEN HEADLINE AND VSL

4. PRIMARY CTA — DIRECTLY UNDER THE VSL
   "Schedule Your Briefing Call" button (or equivalent action)
   Subtle line below: "15 min · No obligation · Direct with the team"

5. METRICS BAR (dark background)
   3 large metrics in a horizontal row: Min investment | Distribution frequency | Team AUM

6. WHY [BRAND] — value prop section
   5-6 stat cards with checkmarks or border-top dividers
   Each stat: large serif number + short label

7. SHARE CLASSES (or PRICING/TIERS)
   2-column comparison with featured class highlighted
   Min investment, fees, hurdle rates, key features

8. ACTIVE PORTFOLIO / PROJECTS
   3-column grid of project cards
   Each: location label + project name + 1-line description

9. HOW IT WORKS (dark background, gold accents)
   3 numbered steps with serif titles

10. CTA / CALENDAR SECTION (dark brand color background)
    Centered header: "Schedule your investor call" + concise subheading
    Two-column split:
      LEFT: "What we'll cover" h3 + intro paragraph + 5 arrow-bullet points + phone/email with icons
      RIGHT: Custom calendar widget mockup that FUNCTIONS as a Calendly link (see Calendar Section below)

11. FOOTER (dark background)
    Logo + city + phone | full disclaimer (Reg D 506(c) language)
```

### Step 3 — Calendar section — wire to user's Calendly

**User's Calendly link (ALWAYS use this):** `https://calendly.com/ziyad-leadfins/30min`

Every "Schedule a call" / "Book a briefing" / "15 min" / "Confirm & book" CTA on the page — the nav CTA, hero CTA, final CTA, and the calendar-section confirm button — MUST have `href="https://calendly.com/ziyad-leadfins/30min"` and `target="_blank"`. No JS alerts, no placeholder `href="#"`.

**Calendar section layout — two options:**

**Option A (default, premium styled mockup + wired button):** Build a custom HTML/CSS calendar mockup in the prospect's brand that looks like a real booking widget. The confirm button and all CTA buttons on it link to Calendly in a new tab.

- **Header:** Month/Year + prev/next arrow buttons (right side) — static
- **Grid:** 7-column day labels (Sun-Sat) + 5-6 rows of date cells — muted for past, highlighted for "selected"
- **Time slots:** 6 buttons in a 3-column grid (9AM, 10AM, 11AM, 1PM, 2PM, 3PM) — one pre-selected in brand color
- **Confirm button:** Full-width `<a href="https://calendly.com/ziyad-leadfins/30min" target="_blank">Confirm & book call →</a>` styled in brand color

**Option B (when prospect's brand is minimal/technical):** Embed the actual Calendly inline iframe:
```html
<iframe src="https://calendly.com/ziyad-leadfins/30min?embed_domain=[prospect-domain]&embed_type=Inline&hide_event_type_details=1" width="100%" height="700" frameborder="0"></iframe>
```
Wrap in a styled container that matches the rest of the page.

Default to Option A unless the prospect's aesthetic specifically calls for a cleaner inline widget.

### Step 4 — Design system

**Fonts (load from Google Fonts):**
- `Be Vietnam Pro` (300/400/500/600/700) for sans-serif body, nav, buttons, labels
- `Newsreader` (italic 400/500) for serif headlines and emphasis

**Colors:**
- Extract primary brand color from the LOGO (mountain icon color, monogram color — not just generic blue) — this is the true brand
- Background: warm off-white `#fafaf7` (default light theme)
- Card background: pure white
- Dark sections: deep version of brand color (e.g., `#0d1f1a` for green brands, `#0f1a2e` for blue)
- Accent gold: `#b8924a` (for "How it works" step numbers, dark section accents)
- Borders: `#e5e2d8`
- Text: `#0d1f1a` dark, `#5a6478` muted

**Typography sizes:**
- Hero h1: `clamp(40px, 6vw, 64px)` — big, serif, italic emphasis
- Section h2: `clamp(40px, 5.5vw, 64px)` — MUST BE BIG, never less than 40px
- Body: 16-18px sans-serif
- Section tags (uppercase labels): 12px, letter-spacing 2px, brand color

**Italic emphasis pattern:**
Headlines use italic Newsreader for the key phrase, in the brand color:
```
"Invest in residential development where <em>housing is in short supply</em>."
"A team that <em>delivers</em>."
"Where capital is <em>deployed today</em>."
```

### Step 5 — Mobile responsiveness (REQUIRED)

Three breakpoints:
- `1024px` — tablet: tighten padding, projects grid → 2 cols, calendar split → stacked
- `768px` — mobile: nav links hidden, all multi-col grids → 1 col (except why-stats → 2 cols), font sizes scaled, calendar time slots → 2 cols
- `380px` — small phone: why-stats → 1 col, time slots → 1 col

**Test mentally at each breakpoint:** does anything overflow? does text wrap awkwardly? are tap targets ≥ 44px?

### Step 6 — Copy rules

- **Direct, no BS** — never use generic phrases like "trusted partner", "world-class", "premium experience", "tailored solutions"
- **Pull from their actual website** — if their site says "housing is in short supply", use that phrasing
- **Lead with metrics** — concrete numbers beat adjectives
- **Short subheadlines** — 1-2 sentences max, period
- **Use the principal's voice** — first person where applicable
- **Disclaimer must match their securities filing** — Reg D 506(c), accredited investors only, etc.

### Step 7 — Save locally

Save the single-file HTML to:
```
02-Areas/d100-outreach/prospects/[name]/deliverables/landing-page/index.html
```

### Step 8 — Deploy to Vercel (if available)

```bash
cd "02-Areas/d100-outreach/prospects/[name]/deliverables/landing-page"
npx vercel --yes --prod
```

If `npx` not available on this machine, save locally and note in the report that user can deploy manually by uploading the HTML file via Vercel dashboard or running the command on their own machine.

### Step 9 — Self-rate brand fidelity 0-10, iterate until >=8

**Before moving to ads/copy/VSL, rate the deployed landing page on brand fidelity against the prospect's real homepage.** Open both side by side mentally (or re-WebFetch the real site) and score:

- 10 = indistinguishable brand system; feels like a page off their own site
- 8-9 = correct palette, correct typography family, correct hero composition, correct CTA style — only minor asset swaps differ
- 6-7 = right palette but wrong typography vibe (e.g. I used serif when their site is sans) OR right type but wrong hero composition (e.g. left-aligned when theirs is centered) OR wrong CTA treatment
- <6 = generic "institutional premium" template with brand colors painted on top

**If the score is below 8, fix the gaps and redeploy before moving on.** Do not proceed to ad creatives, ad copy, VSL, or package until the landing page rates 8+. Common fixes: switch display font family to match prospect, re-center hero, swap big uppercase buttons for subtle arrow CTAs, match section dark/light rhythm to real site, use actual logo wordmark instead of an invented monogram.

**Include the self-rating and the gaps you identified in the final report** so the user can see the judgment trail: e.g. "Landing page brand fidelity: 9/10. Iterated once — v1 used Fraunces serif but real Exline site is Inter sans; rebuilt with Inter display weights, centered hero, XC monogram."

### Step 10 — Iterate, don't ship first attempt

After delivering v1, ASK THE USER to view it and give feedback. Do NOT continue the pipeline (ads, copy, VSL) until they approve the landing page direction. Common iteration points:
- Brand color (likely needs adjustment from website-CSS to logo-actual)
- Typography family (sans vs serif must match the real site)
- Hero alignment (centered vs left — match the real site)
- CTA treatment (subtle arrow vs bold block — match the real site)
- Layout order (VSL must be under headline, CTA under VSL)
- Subheadline length (often needs trimming)
- Section title size (often needs to be bigger)
- Calendar section design

When they give feedback, apply it and resurface for another review.

### Step 10 — Report

Tell the user:
- Local file path
- Deployment URL (or note if local-only)
- One-line summary of the page
- Placeholders that need their input (Calendly URL substitution, exact phone, video file, etc.)
- Explicitly ask: "View this and tell me what to change before I continue with ads."

---

## Critical rules

1. **VSL goes UNDER the headline.** Never above it. Never with buttons in between.
2. **CTA goes UNDER the VSL.** Not above the VSL.
3. **Headline and subheadline are CENTERED** in the hero.
4. **Subheadline is CONCISE** — 1-2 sentences. Direct.
5. **Brand color from the LOGO**, not from website CSS. Logos hold the true brand color; site CSS is often diluted.
6. **Section titles are BIG** — never under 40px on desktop. Use `clamp(40px, 5.5vw, 64px)`.
7. **Calendar is a CUSTOM widget**, not a Calendly iframe — build it as a styled mockup matching brand.
8. **Mobile responsive at 3 breakpoints** — 1024, 768, 380.
9. **Direct copy from their website** — if they have existing language, use it. Don't paraphrase into generic.
10. **Iterate before continuing** — never run the full D100 pipeline through to ads without landing page approval.
11. **Single-file HTML** — embedded CSS, no external JS, no framework dependencies. Only external resource is Google Fonts.
12. **Be Vietnam Pro + Newsreader** — these two fonts together are the house style.

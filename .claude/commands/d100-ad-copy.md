# /d100-ad-copy — Facebook Ad Copy Generator

Write 6 Facebook ad copy variations (primary text + headline) for a D100 prospect, each targeting a different investor motivation angle.

---

## How to invoke

```
/d100-ad-copy [prospect name]
```

Examples:
- `/d100-ad-copy Carpathian Capital`
- `/d100-ad-copy AREY Group — focus on their distressed multifamily angle`

---

## Prerequisites

- PROSPECT.md must exist at `02-Areas/d100-outreach/prospects/[name]/PROSPECT.md`

---

## Workflow

### Step 1 — Load prospect data

Read PROSPECT.md for:
- Offering name, asset class, location
- Key metrics (IRR, equity multiple, yield, units, purchase price)
- Track record stats
- Unique differentiators
- Principal/CEO name

### Step 2 — Select 6 angles

Pick 6 different angles based on the prospect's asset class and offering. Each angle targets a different reason an accredited investor would invest.

#### Angle library by asset class:

**Multifamily:**
| # | Angle | Hook Direction |
|---|---|---|
| 1 | Discount acquisition | "Bought below market — instant equity" |
| 2 | Cash flow / yield | "Quarterly passive income without landlord headaches" |
| 3 | Track record / safety | "X exits, zero losses — proven operator" |
| 4 | Market thesis | "Why [city] is the #1 market for multifamily right now" |
| 5 | Tax advantage | "Invest $X, deduct $Y in year one" |
| 6 | Comparison / HYSA killer | "Your savings account pays 4%. This pays 14%." |

**Self-storage:**
| # | Angle | Hook Direction |
|---|---|---|
| 1 | Recession-proof | "People downsize. They still need storage." |
| 2 | Low maintenance | "No toilets, no tenants, no midnight calls" |
| 3 | Yield machine | "X% cash-on-cash from a box with a lock" |
| 4 | Expansion play | "Buy at X occupancy, stabilize at 95%+" |
| 5 | Track record | "X facilities, X units, zero losses" |
| 6 | Tax shelter | "Cost segregation on steel buildings = massive write-offs" |

**Industrial / Mixed:**
Adapt angles to match the specific asset class. Always include: yield, track record, market thesis, tax benefit, comparison, and one unique differentiator.

### Step 3 — Write 6 ad copies

Each ad copy consists of:

**Primary Text** (the body copy above the image — 3-5 short paragraphs):
- Line 1: Hook — pattern interrupt or bold claim with a specific number
- Line 2-3: Expand with 1-2 supporting details or proof points
- Line 4: Brief credibility line (track record, co-investment, etc.)
- Line 5: CTA — "See the full offering" or "Request the investor brief"

**Headline** (bold text below the image — under 40 characters):
- Short, punchy, metric-driven
- Examples: "32% Target IRR", "274 Units. Phoenix.", "$100K → $220K in 3 Years."

**Description** (smaller text below headline — one line):
- Reinforce the angle or add urgency
- Examples: "Limited allocation remaining", "Accredited investors only"

### Step 4 — Copy style rules

- **Direct copy** — no fluff, no storytelling preamble. Lead with the number or the claim.
- **Short sentences.** Period after each statement. Creates rhythm and authority.
- **One idea per line.** Don't stack multiple metrics in a single sentence.
- **Use line breaks liberally** — Facebook truncates after 3 lines, so front-load the hook.
- **Accredited investor language** — assume financial literacy. No "imagine if" or "what if" openers.
- **Include disclaimer** — end every primary text with: "Accredited Investors Only. Past performance is not indicative of future results."
- **Match the prospect's brand voice** — if they're formal, stay formal. If they're bold, be bold.

### Step 5 — Save output

Save all 6 ad copies to:
```
02-Areas/d100-outreach/prospects/[name]/deliverables/ad-copy/ad-copy-variations.md
```

Format each as:

```markdown
## Ad Copy #1 — [Angle Name]

**Primary Text:**
[copy here]

**Headline:** [headline]
**Description:** [description]

---
```

### Step 6 — Report

Tell the user:
- File path where copies are saved
- One-line summary of each angle
- Note which copies pair best with which ad creative angles (from /ad-creation)

---

## Notes

- These are the written copy ONLY — they pair with the static image ads from `/ad-creation`
- Never invent metrics — all numbers must come from PROSPECT.md
- Each copy must stand alone — a prospect scrolling Facebook should understand the offer from the copy alone
- Front-load value — the first 3 lines must be strong enough to make someone click "See more"

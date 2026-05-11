# /d100-vsl-script — VSL Script Generator

Write a 5-6 minute direct-response VSL script for a D100 prospect and present it as a clean, scrollable one-page HTML site.

---

## How to invoke

```
/d100-vsl-script [prospect name]
```

Examples:
- `/d100-vsl-script Carpathian Capital`
- `/d100-vsl-script AREY Group — focus on their Phoenix multifamily offering`

---

## Prerequisites

- PROSPECT.md must exist at `02-Areas/d100-outreach/prospects/[name]/PROSPECT.md`

---

## Workflow

### Step 1 — Load prospect data

Read PROSPECT.md for:
- Offering details (property, returns, terms, minimums)
- Track record (exits, AUM, IRR, loss record)
- Principal/CEO name (they're the one "speaking")
- Unique differentiators (co-investment, tax benefits, market thesis)
- Brand colors and tone

### Step 2 — Write the VSL script

**Total length: 5-6 minutes** (~750-900 words when spoken)

**Tone: Direct.** These are accredited investors. They understand finance. Don't over-explain. Don't do heavy problem/agitation. State the opportunity clearly and let the numbers do the work.

#### Script structure (6 sections):

**1. HOOK (15-20 seconds)**
- Open with the single most compelling number or claim
- Name the offering immediately
- Example: "We just acquired 274 units in Phoenix at $150K per unit — 31% below what the previous owner paid. Here's why that matters for your portfolio."

**2. THE OPPORTUNITY (60-90 seconds)**
- What the deal is: property name, location, units, asset class
- Why NOW: market catalyst, distressed acquisition, off-market sourcing
- The thesis in 2-3 sentences — why this specific deal will generate returns
- Key metrics: purchase price, target IRR, equity multiple, cash-on-cash

**3. THE NUMBERS (60-90 seconds)**
- Break down the return structure clearly
- Year-by-year cash flow if available (e.g., "11% year 1, 14% year 2, 17% year 3")
- Exit projection: "Your $[min investment] becomes $[exit value] in [hold period]"
- Distribution frequency (quarterly, monthly)
- Minimum investment

**4. TRACK RECORD / PROOF (45-60 seconds)**
- Total transaction history
- Number of exits and realized returns
- Loss record ("X exits. Zero losses.")
- Co-investment or alignment details
- Brief mention of team experience

**5. TERMS & STRUCTURE (30-45 seconds)**
- Hold period
- Distribution schedule
- Tax benefits if applicable (depreciation, cost segregation)
- GP/LP structure highlights
- Minimum investment (repeat)

**6. CTA (15-20 seconds)**
- Direct ask: schedule a briefing call
- What happens on the call (15-min overview, Q&A, receive full offering docs)
- Urgency if applicable (limited allocation, closing date)
- Repeat principal's name: "I'm [Name], [Title] at [Company]. Let's talk."

### Step 3 — Format as a scrollable one-page site

Build a single HTML file with embedded CSS. The script is presented as a clean, sequential reading experience:

```
HEADER
  Brand logo + company name
  "Video Sales Letter Script — [Offering Name]"

SECTION 1: HOOK
  Section label in small caps
  Script text in large, readable serif font
  Speaker notes in subtle italic (e.g., "[Show property aerial]")

SECTION 2: THE OPPORTUNITY
  Same format — clear section break, readable text

SECTION 3: THE NUMBERS
  Key metrics displayed as styled callout cards within the text flow

SECTION 4: TRACK RECORD
  Same format

SECTION 5: TERMS & STRUCTURE
  Same format

SECTION 6: CTA
  Emphasized final section with bold text

FOOTER
  Word count + estimated read time
  Disclaimer
```

**Design rules:**
- Use prospect's brand colors for accents and section dividers
- Large readable font (18-20px equivalent)
- Lots of whitespace between sections
- Mobile responsive
- No clutter — this is meant to be read top to bottom in one sitting
- Subtle section numbers or labels for navigation
- No external dependencies — pure HTML/CSS

### Step 4 — Save locally

Save to:
```
02-Areas/d100-outreach/prospects/[name]/deliverables/vsl-script/index.html
```

Also save the raw script as markdown:
```
02-Areas/d100-outreach/prospects/[name]/deliverables/vsl-script/script.md
```

### Step 5 — Report

Tell the user:
- Local file paths (HTML + markdown)
- Word count and estimated duration
- One-line summary of the hook and CTA
- Any missing data that was left as placeholders

---

## Notes

- The speaker is the prospect's principal/CEO — write in their voice, first person
- Never invent metrics — if data is missing, leave a [PLACEHOLDER] and flag it
- Direct copy only — no "imagine this" or "what if" openers. State facts, state returns, state the ask.
- The HTML version is for the prospect to consume easily — it's NOT the teleprompter version
- Keep sentences short. Use periods. Create rhythm. This script will be spoken aloud.
- Every section should be skimmable — if someone reads only the bold/highlighted parts, they should still understand the offer

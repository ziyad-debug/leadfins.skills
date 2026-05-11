# /d100-research — Prospect Research & Qualification

Research a D100 prospect, extract brand data, offering metrics, and current ad analysis. Output a complete PROSPECT.md ready for deliverable production.

---

## How to invoke

```
/d100-research [company name] — [website URL]
```

Examples:
- `/d100-research Carpathian Capital — https://carpathiancapital.com`
- `/d100-research AREY Group — https://areygroup.com`
- `/d100-research Qila Capital — they do self-storage, here's their site https://qilacapital.com`

---

## Workflow

### Step 1 — Scrape the website

Fetch the prospect's website and extract:
- Company name, tagline, principal/CEO name
- Logo URL (direct image link)
- Brand colors (exact hex codes from CSS or visual inspection)
- Typography style (serif/sans-serif)
- Brand tone (professional, educational, aggressive, etc.)
- All property/fund images

### Step 2 — Extract offering data

From the website and any provided PDFs/decks:
- Current offering name (property, fund, deal)
- Location, units, asset class
- Target IRR, equity multiple, cash-on-cash yield
- Hold period, minimum investment, purchase price
- Track record: total AUM, exits, historical returns, loss record
- Any unique differentiators (co-investment, tax benefits, market thesis)

### Step 3 — Analyze their current ads

Note: You cannot scrape Facebook Ad Library directly. Instead:
- Ask the user if they've reviewed the prospect's ads in Ad Library
- If the user provides screenshots or notes, analyze them
- If the user provides a CSV export, parse it
- Assess: number of active ads, formats (static/video/carousel), copy quality, creative quality, landing page quality

### Step 4 — Identify gaps

Based on research, identify what's weak or missing:
- Poor ad creatives? → prioritize static ad deliverables
- Weak copy? → prioritize ad copy variations
- No VSL or video? → prioritize VSL script
- Bad landing page? → prioritize landing page
- No funnel? → full package

### Step 5 — Create PROSPECT.md

Create the prospect folder and file:
```
02-Areas/d100-outreach/prospects/[company-name-kebab]/
├── PROSPECT.md
└── .env (if any API keys needed)
```

Use the template from `02-Areas/d100-outreach/PROSPECT-TEMPLATE.md` and fill in all extracted data.

### Step 6 — Update prospect list

Add the prospect to `02-Areas/d100-outreach/prospect-list.md` with status `RESEARCH`.

### Step 7 — Report

Tell the user:
- Summary of what was found
- Recommended deliverables (ranked by impact)
- Any missing info needed before production
- Confirm ready to proceed to deliverable production

---

## Notes

- Never guess metrics — if a number isn't on the website or in provided materials, leave it blank and ask
- Always save the logo URL — it's needed for ad creatives
- If the prospect has multiple offerings, ask which one to target
- Brand colors must be exact hex codes, not approximations

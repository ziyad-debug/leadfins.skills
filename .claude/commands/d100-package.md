# /d100-package — D100 Presentation Package

Bundle all D100 deliverables into a clean one-page presentation site and prepare the outreach message.

---

## How to invoke

```
/d100-package [prospect name]
```

Examples:
- `/d100-package Carpathian Capital`
- `/d100-package AREY Group`

---

## Prerequisites

All deliverables should be completed first:
- Landing page (deployed to Vercel)
- 4 static ad creatives (PNGs)
- 6 ad copy variations (markdown)
- VSL script (HTML + markdown)

If any are missing, flag which ones and ask if the user wants to proceed without them.

---

## Workflow

### Step 1 — Gather all deliverables

Read from the prospect's folder:
```
02-Areas/d100-outreach/prospects/[name]/deliverables/
├── landing-page/index.html          → get Vercel URL
├── ad-creatives/*.png               → embed images
├── ad-copy/ad-copy-variations.md    → pull all 6 copies
├── vsl-script/index.html            → link or embed
```

Also read PROSPECT.md for:
- Company name, principal name
- Key gaps identified during research
- Brand colors for styling the package

### Step 2 — Write the cover message

Draft an outreach message (used for email + LinkedIn). Structure:

```
Subject: We Built This For [Company Name]

Hi [Principal Name],

[1 sentence: who you are and what your agency does]

[1-2 sentences: what you noticed about their current ads/funnel — the gap]

[1 sentence: what you built for them to demonstrate what's possible]

Here's everything:

1. VSL Landing Page — [one-line description + link]
2. 4 Static Ad Creatives — [one-line description]
3. 6 Ad Copy Variations — [one-line description]
4. VSL Script — [one-line description]

[See the full package here: [package link]]

[1 sentence CTA: open to a 15-min call to walk through it?]

Best,
[Your name]
```

**Tone:** Professional, direct, confident. Not salesy. Let the work speak for itself.

### Step 3 — Build the presentation site

Create a single HTML page that showcases all deliverables. Structure:

```
HERO / COVER
  "We Built This For [Company Name]"
  Your agency logo/name (small)
  Date

SECTION 1: THE PROBLEM
  2-3 sentences on what you identified (weak creatives, no funnel, etc.)
  Keep it respectful — frame as "opportunity" not "you're doing it wrong"

SECTION 2: LANDING PAGE
  Screenshot/preview of the landing page
  Link to the live Vercel deployment
  Brief note on what it does

SECTION 3: AD CREATIVES
  Grid of all 4 static ad images (2x2)
  Below each: the angle name and headline

SECTION 4: AD COPY
  All 6 ad copy variations displayed cleanly
  Each in a styled card with angle label

SECTION 5: VSL SCRIPT
  Embedded or linked to the scrollable VSL script page
  Word count and duration noted

SECTION 6: NEXT STEPS
  "Ready to implement? Let's talk."
  CTA button: "Schedule a 15-Minute Briefing"
  Contact info

FOOTER
  Your agency name
  Disclaimer if needed
```

**Design rules:**
- Clean, minimal, premium design
- Dark background with light text OR light background with dark text — choose based on prospect's brand
- Mobile responsive
- Smooth scroll between sections
- Each section clearly separated with whitespace
- No external dependencies — pure HTML/CSS
- Load ad creative PNGs as base64 embedded images (so the page works as a single file)

**Deliverable section subtitle rule (STRICT):**

Every deliverable section (Landing Page, Ad Creatives, Ad Copy, VSL Script) must have exactly ONE plain-terms sentence under its headline that describes what the deliverable is + the benefit it creates for the prospect's business. NO more than one sentence.

FORBIDDEN in these subtitles — the prospect does not care:
- Brand palette names or hex codes ("navy and green brand system", "warm cream background")
- Typography or font family names ("Montserrat + Open Sans", "DM Sans typography", "Playfair serif")
- Layout or composition terminology ("DC monogram medallion", "stat strip", "three-column layout", "hero with embedded VSL placeholder")
- Production format detail ("scrollable page", "single-file HTML", "base64 embedded")
- Craft meta-commentary ("composed on the brand palette", "editorial photorealistic centerpiece", "rotate against each other in a 5 to 7 day test window", "front-loads a hard number so the hook survives Facebook's mobile truncation")
- Raw structural outlines ("Founder voice. Hook, opportunity, numbers, track record, terms, CTA.")
- Voice/tone labels ("Institutional multifamily voice. Leads with numbers.")

REQUIRED — lead with what it is + what it does for them:
- ✅ "A dedicated investor page that walks an accredited LP from the first-touch ad straight to a booked intro call, so every dollar of paid-social spend lands on a page built to convert into the [program]."
- ✅ "Four ready-to-run Facebook creatives that put the [firm] track record directly in front of [audience] on Meta, so you can start filling the intake pipeline the week they go live."
- ✅ "Six ad copy variations paired with the creatives above, each targeting a different [audience] motivation so the program keeps finding new leads as audiences fatigue over a full 90 day test cycle."
- ✅ "A ready-to-record 5-minute briefing that carries the [firm] story from hook to booked intro call, so warm leads who land on the page watch one video and arrive on the call already qualified."

Before saving the presentation HTML, re-read the 4 deliverable subtitles and strip any sentence that talks about *how* it was built (palette / fonts / layout / format / production process) instead of *what it is + what it does for them*.

### Step 3.5 — Embed Slack tracking + d100-stats shim (REQUIRED)

In addition to the Slack-pinging block below, every package must also include a small "track shim" script that mirrors every Slack webhook call into our `d100-stats` Vercel endpoint at `https://d100-stats.vercel.app/api/track`. This is what feeds the engagement section of the D100 dashboard. The shim is at the end of this section and goes BEFORE `</body>` (after the Slack tracking script). It is idempotent — if the file already contains `__d100_track_shim__` do not add it twice.

Every presentation page must include a Slack webhook tracking script so the user gets a ping when a prospect opens it.

**Load the webhook:**
- Read `SLACK_D100_WEBHOOK` from the workspace root `.env` file
- If missing, ask the user for it (setup: slack.com → Apps → Create App → Incoming Webhooks → add to their `#d100-activity` channel)

**Insert this script block just before `</body>` in `presentation/index.html`** — replace the `WEBHOOK` and `PROSPECT` constants:

```html
<script>
(() => {
  const WEBHOOK = "[SLACK_D100_WEBHOOK]";
  const PROSPECT = "[Prospect Name]";
  // Self-exclusion: ?me=ziyad sets a 10-yr cookie; later visits bail out completely
  const __p = new URLSearchParams(window.location.search);
  if (__p.get("me") === "ziyad") {
    document.cookie = "is_ziyad=true; max-age=315360000; path=/; SameSite=Lax";
    const __u = new URL(window.location); __u.searchParams.delete("me");
    window.history.replaceState({}, "", __u.toString());
  }
  if (document.cookie.indexOf("is_ziyad=true") !== -1) return;
  const params = new URLSearchParams(location.search);
  const tag = (params.get("v") || "").trim().toLowerCase();
  const isInternal = /^(self-|friend-|team-)/.test(tag);
  const isTagless = tag === "";
  const indicator = isTagless ? "[TAGLESS]" : isInternal ? "[INTERNAL]" : "[PROSPECT]";
  const category = isTagless ? "No `?v=` tag in URL" : isInternal ? "Internal test (ignore)" : "Prospect visit";
  const label = isTagless ? "(no tag)" : tag;
  const ua = navigator.userAgent;
  const device = /iPhone|Android|Mobile/.test(ua) ? "Mobile" : /iPad|Tablet/.test(ua) ? "Tablet" : "Desktop";
  const browser = /Edg\//.test(ua) ? "Edge" : /Chrome/.test(ua) ? "Chrome" : /Safari/.test(ua) ? "Safari" : /Firefox/.test(ua) ? "Firefox" : "Other";
  const ref = document.referrer ? `\n↩️ Referrer: ${document.referrer}` : "";
  const visitKey = `d100_visit_${PROSPECT}_${label}`;
  let visits = 1;
  try { visits = parseInt(localStorage.getItem(visitKey) || "0") + 1; localStorage.setItem(visitKey, String(visits)); } catch (e) {}
  const visitLabel = visits === 1 ? "1st visit" : visits === 2 ? "2nd visit 🔁" : `+2nd visit 🔁🔁 (total: ${visits})`;
  const startTime = Date.now();
  let geo = "";
  let sent = { open: false, exit: false };
  let activeMs = 0, lastActivity = Date.now();
  const IDLE_THRESHOLD = 30000;
  const bumpActive = () => { const now = Date.now(); if (now - lastActivity < IDLE_THRESHOLD) activeMs += now - lastActivity; lastActivity = now; };
  ["mousemove","scroll","keydown","click","touchstart"].forEach(ev => window.addEventListener(ev, bumpActive, { passive: true }));
  let maxScrollPct = 0;
  const updateScroll = () => { const h = document.documentElement; const pct = Math.min(100, Math.round(((h.scrollTop + window.innerHeight) / h.scrollHeight) * 100)); if (pct > maxScrollPct) maxScrollPct = pct; };
  window.addEventListener("scroll", updateScroll, { passive: true }); updateScroll();
  const sectionTimes = {}, sectionEntered = {};
  const io = new IntersectionObserver((entries) => {
    entries.forEach(e => {
      const t = e.target.dataset.track; if (!t) return;
      if (e.isIntersecting && !sectionEntered[t]) sectionEntered[t] = Date.now();
      else if (!e.isIntersecting && sectionEntered[t]) { sectionTimes[t] = (sectionTimes[t]||0) + (Date.now() - sectionEntered[t]); sectionEntered[t] = null; }
    });
  }, { threshold: 0.5 });
  document.querySelectorAll("section").forEach(s => { const raw = (s.querySelector(".section-tag")?.textContent || "").trim(); const txt = raw.replace(/^\d+\s*[·•.\-]\s*/, "").trim(); if (txt) { s.dataset.track = txt; io.observe(s); } });
  const clicks = [];
  document.addEventListener("click", (e) => { const a = e.target.closest("a, button"); if (!a) return; const txt = (a.textContent || a.getAttribute("aria-label") || a.href || "link").trim().slice(0, 60); clicks.push(txt); }, true);
  fetch("https://ipapi.co/json/").then(r => r.json()).then(d => { if (d && d.city) geo = `${d.city}, ${d.region || d.country_name || ""}`.trim(); }).catch(() => {});
  setTimeout(() => {
    if (sent.open) return; sent.open = true;
    const body = { text: `${indicator} *${PROSPECT} package — opened* — \`${label}\`\n📂 ${category}\n👁 ${visitLabel}\n💻 ${device} · ${browser}${geo ? `\n📍 ${geo}` : ""}${ref}` };
    fetch(WEBHOOK, { method: "POST", body: JSON.stringify(body) }).catch(() => {});
  }, 10000);
  const scoreSession = (activeS, scrollPct, clickCount, visitCount) => {
    if (visitCount >= 2 || clickCount >= 1 || activeS >= 90) return "🔥 HOT";
    if (activeS >= 30 || scrollPct >= 60) return "🌤 WARM";
    return "❄️ COLD";
  };
  window.addEventListener("beforeunload", () => {
    if (sent.exit) return; sent.exit = true; bumpActive();
    Object.keys(sectionEntered).forEach(t => { if (sectionEntered[t]) sectionTimes[t] = (sectionTimes[t]||0) + (Date.now() - sectionEntered[t]); });
    const totalS = Math.round((Date.now() - startTime) / 1000);
    const activeS = Math.round(activeMs / 1000);
    const clickCount = clicks.length;
    const score = isInternal || isTagless ? "" : `\n🎯 ${scoreSession(activeS, maxScrollPct, clickCount, visits)}`;
    const sectionSummary = Object.entries(sectionTimes).filter(([,ms]) => ms >= 1000).sort((a,b) => b[1]-a[1]).map(([n,ms]) => `  • ${n}: ${Math.round(ms/1000)}s`).join("\n");
    const clickSummary = clickCount > 0 ? `\n🖱 Clicks (${clickCount}): ${clicks.slice(0,5).map(c => `"${c}"`).join(", ")}` : "";
    const sectionBlock = sectionSummary ? `\n📊 Time per section:\n${sectionSummary}` : "";
    const text = `${indicator} *${PROSPECT} — session ended* — \`${label}\`${score}\n📂 ${category}\n👁 ${visitLabel}\n💻 ${device} · ${browser}${geo ? `\n📍 ${geo}` : ""}\n⏱ ${totalS}s total · ${activeS}s active\n📏 Scrolled ${maxScrollPct}% of page${sectionBlock}${clickSummary}${ref}`;
    navigator.sendBeacon(WEBHOOK, JSON.stringify({ text }));
  });
})();
</script>
```

**Also insert this shim block right before `</body>` (in addition to the Slack script above):**

```html
<script>
/* __d100_track_shim__ */
(function(){
  if(document.cookie.indexOf('is_ziyad=true') !== -1) return;
  var ENDPOINT = 'https://d100-stats.vercel.app/api/track';
  function parse(t){if(!t)return null;var nm=t.match(/\*([^*]+)\*/);if(!nm)return null;var k='open';if(/exit|session ended/i.test(t))k='exit';else if(/click/i.test(t))k='click';return{prospect:nm[1].trim(),kind:k,geo:((t.match(/(?:Location|📍):?\s*([^\n]+)/)||[])[1]||'').trim()||null,time_s:parseInt((t.match(/Total time:?\s*(\d+)s/)||t.match(/⏱\s*(\d+)s/)||[])[1])||null,score:(t.match(/HOT|WARM|COLD/)||[])[0]||null,label:(t.match(/Clicked:\s*"([^"]+)"/)||[])[1]||null,device:(t.match(/Device:?\s*([^\s\n]+)/)||t.match(/💻\s*([^\s\n]+)/)||[])[1]||null};}
  function fwd(p){if(!p)return;try{var json=JSON.stringify(p);var b=new Blob([json],{type:'text/plain'});if(navigator.sendBeacon)navigator.sendBeacon(ENDPOINT,b);else fetch(ENDPOINT,{method:'POST',mode:'no-cors',headers:{'Content-Type':'text/plain'},body:json,keepalive:true}).catch(function(){});}catch(e){}}
  var _f=window.fetch;window.fetch=function(u,o){try{if(typeof u==='string'&&u.indexOf('hooks.slack.com')!==-1&&o&&o.body){var t=typeof o.body==='string'?JSON.parse(o.body).text:(o.body&&o.body.text);if(t)fwd(parse(t));}}catch(e){}return _f.apply(this,arguments);};
  var _b=navigator.sendBeacon?navigator.sendBeacon.bind(navigator):null;if(_b){navigator.sendBeacon=function(u,d){try{if(typeof u==='string'&&u.indexOf('hooks.slack.com')!==-1){if(d instanceof Blob)d.text().then(function(s){try{fwd(parse(JSON.parse(s).text));}catch(e){}});else if(typeof d==='string')fwd(parse(JSON.parse(d).text));}}catch(e){}return _b(u,d);};}
})();
</script>
```

**Also generate** `presentation/TAGGED-URLS.md` listing:
- 🟢 Prospect URLs (no prefix): `[DEPLOYED_URL]/?v=[prospect-slug]-[role]` — CEO, IR, analyst, generic
- ⚪ Internal URLs (prefixed): `self-test`, `self-mobile`, `friend-[name]`, `team-[name]`
- Explain that tags without `self-/friend-/team-` prefixes = prospect (🟢 in Slack), with those prefixes = internal (⚪), no tag at all = ⚠️ tagless warning.

### Step 4 — Save and auto-deploy to Vercel

Save to:
```
02-Areas/d100-outreach/prospects/[name]/deliverables/presentation/index.html
```

**Auto-deploy (required, no manual dashboard step):**

Run from the workspace root:
```bash
bash hooks/deploy-vercel.sh [prospect-slug] "02-Areas/d100-outreach/prospects/[name]/deliverables/presentation"
```

- `[prospect-slug]` = kebab-case prospect name (e.g. `carpathian-capital`, `arey-group`). This becomes the Vercel project name and produces a clean URL `https://[prospect-slug].vercel.app`.
- The script loads `VERCEL_TOKEN` from `.env`, uploads all files under the folder (skipping internal `TAGGED-URLS.md` and `outreach-message.md`), creates/updates the Vercel project, and deploys to production.
- Script echoes the unique deployment URL. The clean primary alias is always `https://[prospect-slug].vercel.app` — use this in TAGGED-URLS.md and the outreach message.
- If the script errors (token missing, API error), read the error and fix; do not fall back to manual dashboard deploy.

**After deploy, replace `[DEPLOYED_URL]` placeholders** in `TAGGED-URLS.md` and `outreach-message.md` with `https://[prospect-slug].vercel.app`:
```bash
sed -i "s|\[DEPLOYED_URL\]|https://[prospect-slug].vercel.app|g" \
  "02-Areas/d100-outreach/prospects/[name]/deliverables/presentation/TAGGED-URLS.md" \
  "02-Areas/d100-outreach/prospects/[name]/deliverables/outreach-message.md"
```

### Step 5 — Save the outreach message

Save the email/LinkedIn message to:
```
02-Areas/d100-outreach/prospects/[name]/deliverables/outreach-message.md
```

### Step 6 — Update prospect status

Update PROSPECT.md status to `READY` (or `SENT` if the user confirms they've sent it).
Update `prospect-list.md` with the new status.

### Step 7 — Report

Tell the user:
- Package site file path (and Vercel URL if deployed)
- Outreach message file path (ready to copy-paste into email/LinkedIn)
- Checklist: all deliverables included? anything missing?
- Reminder to personalize the outreach message before sending

---

## Notes

- The package site must work as a standalone HTML file — no external image URLs that might break
- Embed ad creative PNGs as base64 so the single file is self-contained
- The cover message should be concise — under 150 words. Let the package link do the heavy lifting.
- Adapt the "problem" framing to be specific to what you actually found — never use generic language
- If the prospect's brand is dark/premium, match that in the presentation. If it's clean/light, match that.

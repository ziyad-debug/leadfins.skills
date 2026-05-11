# Leadfins Skills

The Claude Code skills, custom commands, and PARA workspace hooks used by Leadfins.

This repo is a **sanitized clone** — only the reusable workflows live here. No client data, no environment files, no project folders.

---

## What's inside

```
.
├── CLAUDE.md                    Agency workspace bootstrap & rules
├── .claude/
│   ├── settings.json            Hook configuration (PARA enforcement, secrets protection)
│   └── commands/                Custom slash commands (see list below)
├── hooks/                       PARA hook scripts referenced by settings.json
└── .gitignore                   Excludes client folders + secrets
```

### Custom commands (`.claude/commands/`)

| Command | What it does |
|---|---|
| `/setup-para` | Scaffolds the 6 PARA folders in any workspace |
| `/clean-leads` | Lead-cleaning pipeline (keyword filter → Haiku scoring → website verification) |
| `/ad-creation` | Static ad creative generator (Editorial Premium layout, fal.ai nano-banana-pro) |
| `/d100` | Full D100 pipeline (research → vsl → landing page → ad copy → package) |
| `/d100-research` | Prospect research & qualification |
| `/d100-vsl-script` | VSL script generator |
| `/d100-landing-page` | VSL landing page generator |
| `/d100-ad-copy` | Facebook ad copy generator |
| `/d100-package` | Presentation package generator |

### Hooks (`hooks/`)

Bash scripts that the `.claude/settings.json` references on `PreToolUse`, `PostToolUse`, and `SessionStart` events:

- `protect-secrets.sh` — Blocks writes that would leak API keys / tokens into source files. Allows writes to `.env`.
- `enforce-para.sh` — Prevents file creation outside the 6 PARA folders.
- `restrict-account-writes.sh` — Blocks unauthorized write actions on third-party APIs (Meta, Close, etc.) unless explicitly authorized.
- `load-para-context.sh` — Loads a workspace snapshot at session start.
- `log-file-creation.sh` — Audit trail of every file created.
- `inbox-reminder.sh` — Reminds when `00-Inbox/` accumulates 5+ unsorted items.
- `deploy-vercel.sh` — Helper used during landing-page workflows.

---

## How to use

1. Clone this repo into the root of a new workspace (or copy its files in).
2. Install [`jq`](https://stedolan.github.io/jq/) and make sure `hooks/*.sh` are executable (`chmod +x hooks/*.sh`).
3. Create the 6 PARA folders (`00-Inbox` … `05-Goals`) by running `/setup-para`, or via:
   ```bash
   mkdir -p 00-Inbox 01-Projects 02-Areas 03-Resources 04-Archives 05-Goals
   ```
4. Add a workspace-root `.env` (excluded by `.gitignore`) with whatever keys the commands you use need: `ANTHROPIC_API_KEY`, `FAL_API_KEY`, `PORKBUN_API_KEY`, etc.
5. Restart Claude Code at the workspace root. `CLAUDE.md` loads automatically; the hooks fire from `.claude/settings.json`.

---

## Third-party skills referenced

Several commands assume the following community / Anthropic skills are installed at `~/.claude/skills/`:

- `impeccable` — frontend audit / polish framework
- `frontend-design` — distinctive frontend generation
- `brandkit` — brand-kit board generator
- `cold-email-generator` — cold-email sequence writer
- `image-to-code` / `imagegen-frontend-web` / `imagegen-frontend-mobile` — image-led UI generation

These are not included in this repo. Install them separately if you want full coverage.

---

## What's *not* in this repo (and why)

- **`.env` files** — every secret lives in `.env`, never committed
- **`01-Projects/` / `02-Areas/` / `03-Resources/` / `04-Archives/` / `05-Goals/`** — client work, prospects, archives, plans
- **`.claude/projects/` (memory files)** — per-project memories that mention real clients
- **`.vercel/` folders** — deployment metadata
- **`tmp/` and `Output/`** — generated artifacts

`.gitignore` enforces all of the above.

---

## License

Private. All rights reserved.

---
name: clean-leads
description: Run the full lead cleaning pipeline (keyword filter → Haiku scoring → website verification with LLM cascade).
---

# /clean-leads — Full Lead Cleaning Pipeline

End-to-end filter for a raw lead list down to verified ICP matches. Uses the approach Shen described: rule-based prefilter, cheap LLM scoring on metadata, then website scraping + LLM cascade (Haiku → Gemini → Opus) on the survivors.

## Usage

```
/clean-leads <raw-csv-path> [--skip-verify] [--url-col Website]
```

## Pipeline stages

Work through these in order. After each stage, report counts to the user.

### Stage 1 — Rule-based filter (free)
Run `python 02-Areas/lead-cleaning/scripts/filter-leads.py` against the raw CSV.
Outputs:
- `02-Areas/lead-cleaning/cleaned/stage1-keep.csv`
- `02-Areas/lead-cleaning/cleaned/stage1-reject.csv`
- `02-Areas/lead-cleaning/ambiguous/stage1-review.csv`

### Stage 2 — Haiku metadata scoring (cheap)
Run `python 02-Areas/lead-cleaning/scripts/score-ambiguous.py`.
Outputs `cleaned/stage2-keep.csv` and `cleaned/stage2-reject.csv`.

### Stage 3 — Website verification (LLM cascade)
Concatenate `stage1-keep.csv` + `stage2-keep.csv` into `cleaned/pre-verify.csv`, then run:

```bash
python 02-Areas/lead-cleaning/scripts/verify-websites.py \
  --input 02-Areas/lead-cleaning/cleaned/pre-verify.csv \
  --output 02-Areas/lead-cleaning/cleaned/stage3-verified.csv \
  --url-col Website \
  --criteria "<ICP criteria from CLEANING.md>"
```

This visits each website (HTTPX → Jina → Playwright fallback), then cascades Haiku → Gemini (if `GOOGLE_API_KEY` set) → Opus. Final verdicts and confidence land in `stage3-verified.csv`.

Skip Stage 3 with `--skip-verify` for a fast-only run.

### Final
Filter `stage3-verified.csv` to rows where `verdict = KEEP` → `cleaned/final.csv`. Report total KEEP count and estimated cost.

## Prerequisites

- `ANTHROPIC_API_KEY` in workspace-root `.env` (required)
- `GOOGLE_API_KEY` in `.env` (optional — enables Gemini second opinion)
- `pip install anthropic httpx playwright google-generativeai && playwright install chromium` (one-time)

## Guardrails

- Never send the full raw CSV to an LLM.
- If the raw list exceeds 20k rows, warn the user and ask to confirm before Stage 3 (scraping takes ~15 min per 1k rows).
- If `verify-websites.py` crashes mid-run, its streamed output CSV preserves progress — resume by filtering already-processed URLs.

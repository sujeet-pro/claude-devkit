# unslop — Workflow

Four fast phases. Read-only unless `--write` is explicitly set.

## Phase 1 — Diagnose & Audience Lock

- Infer `--audience` if not provided (`exec` for VPs/Directors/business stakeholders, `pm` for product leads, `engineer` for Senior+ devs, `mixed` for layered exec-top / detail-bottom) and state it in one line.
- Scan the draft for:
  1. Slop triggers (see `rules.md`).
  2. Buried ledes (where the actual point/ask sits in paragraph 3 instead of line 1).
  3. Walls of prose that should be a table, bullet matrix, or compact Mermaid/ASCII diagram.
  4. Uncited major factual claims.

## Phase 2 — Visual & Structural Compression

- Lead with the **answer, decision, or ask** in the first 1–2 sentences.
- Convert prose comparisons, option lists, status updates, or architecture flows into **tables or crisp Mermaid/ASCII visuals** wherever fewer words explain more.
- Apply `--mode`:
  - `light`: Keep structure intact; strip AI-isms, tighten wording, humanize rhythm.
  - `standard` (default): Re-order to lead with the point, cut 30–50% of filler, convert walls of text into scannable visuals/tables.
  - `tight`: Executive brevity — compress to the shortest high-signal form possible (one screen max).

## Phase 3 — Rewrite in Principal Engineer Voice

- Apply `../../VOICE.md`: formal yet approachable, conversational clarity, assume domain competence, natural sentence rhythm.
- Add at most one light, tasteful pun or human aside *only* if it fits naturally and never in serious incident/security/sensitive contexts.
- Keep every metric, date, owner, trade-off, and reference link intact.

## Phase 4 — Verify & Deliver

- Run a quick self-check:
  - Any banned slop phrase left? Cut it.
  - Any fact, caveat, or URL dropped or mutated? Restore it.
  - Would a busy VP / Senior Engineer read this in 60 seconds and immediately know what matters?
- Output:
  1. **Rewritten text** (ready to copy-paste, or written to disk if `--write`).
  2. **Changes Made** (3–5 tight bullets: e.g., cut length by ~45%, moved ask to line 1, turned 3 paragraphs into a trade-off table, flagged 1 uncited metric).

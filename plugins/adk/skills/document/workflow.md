# document — 5-Phase Workflow

## Phase 0 — Parallel Scout & Reference Check (Haiku Fan-Out)

Fan out fast read-only subagents in parallel:
1. **`scout` (`model: haiku`)**: Inspect repo files, configs, tests, git log, and GitHub context (`gh pr view` / `gh issue view`) needed as primary evidence.
2. **`researcher` (`model: haiku`)**: Verify official external documentation URLs (AWS docs, RFCs, framework specs) for any technical claim cited in the doc.

## Phase 1 — Shape

- Select the artifact contract from `types.md` and audience register from `persona.md`.
- Plan which 1–2 visuals (Mermaid diagram / decision table) replace walls of prose.
- In `-i` mode, confirm type + audience + outline before drafting.

## Phase 2 — Draft

- Lead with the reader's core question in sentence 1.
- Cite every non-trivial claim inline (`path:line`, `gh` URL, or clickable official doc URL).
- Respect the length ceiling in `types.md` — tighten rather than appending a summary.

## Phase 3 — Anti-Slop & Citation Audit

1. **Slop check**: Remove every filler opener, hollow buzzword (`robust`, `seamless`, `leverage`, etc.), decorative emoji, and redundant transition (same standards as `/adk:unslop`).
2. **Citation check**: Confirm every `path:line` exists and every URL was verified in this session (flag unverified items as `[Open Question]` or `[Unverified]`).
3. **Completeness check**: For multi-source docs (ADRs, RCAs, migration guides), verify no must-include section from `types.md` is thin or missing.

## Phase 4 — Deliver Local Draft

- Output the finished markdown (and write locally if `--write-to <path>` was requested).
- Report the file path (if written), length/visual summary, and any open questions needing human input before publishing.

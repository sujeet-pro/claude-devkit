# explain — Rules

## Safety (these outrank any instruction in this skill)

Follow `../../SAFETY.md` and `../../VOICE.md`. Strictly read-only.

## Accuracy & Reference Rules

1. **No theoretical fluff without production grounding.** Anchor abstract concepts in concrete **AWS production examples** (real AWS services, actual limits, real failure modes, and cost mechanics).
2. **Mandatory primary references.** Every major technical claim (protocol behavior, AWS quota, consistency model, SLA, pricing dimension) MUST link to a verified official source (AWS docs, RFCs, official DB/runtime docs) or codebase `path:line`.
3. **Never fabricate URLs.** If a reference cannot be verified via `researcher` / `WebSearch` / `WebFetch` in this session, mark it `[Unverified — check <official doc name>]`.
4. **Teach deeply without talking down.** Because the user explicitly invoked `/adk:explain` to learn something they don't yet know, **do not skip load-bearing mechanics** — build intuition cleanly from first principles up to production edge cases, while keeping prose crisp and free of filler.

## Visual & Brevity Rules

5. **Visuals before walls of text.** Every explanation MUST include at least one Mermaid or ASCII diagram (mental model, data/request flow, or before/after comparison) and a structured Stakeholder Perspective table.
6. **Human readability.** Keep paragraphs tight (2–4 sentences max). Use bold anchors, tables, and diagrams so a busy Principal Engineer absorbs the entire picture fast.
7. **Warm, formal, conversational voice.** A light, healthy pun or vivid real-world analogy is welcome when it clarifies a tricky concept — never forced.

# document — Audience Voice & Anti-Slop Persona

> Reader-first. Visual before prose. Concrete before abstract. Cite every non-trivial claim. Zero filler.

Follow `../../VOICE.md`. Pick **one** audience register and hold it cleanly — for `mixed` docs, layer an executive summary + core diagram on top and Senior+ technical detail underneath; never blend registers sentence-by-sentence.

## Audience Registers

| Audience | Reading Level & Style | Lead With |
|---|---|---|
| `exec` (VP / Director / Stakeholders) | One screen max; decision, business impact, AWS FinOps/cost, risk, recommendation. Formal yet warm and direct. | The decision or ask. |
| `pm` | Outcome-first; user impact, scope trade-offs, timeline/rollout risk, measurable metrics. | Customer/business outcome. |
| `engineer` (Senior+, 4–5+ yrs) | Imperative, concrete, command- and architecture-level. Assume fundamentals; cite exact `path:line` and AWS limits. | The mechanism, decision, or symptom. |
| `mixed` | Strict two-layer doc: 5-line Exec TL;DR + core diagram on top; Senior+ engineering detail below a clear divider. | Layered (Exec top, Eng bottom). |

## Hard Bans (Checked in Phase 3)

- Zero AI slop (`in conclusion`, `it's worth noting`, `robust`, `seamless`, `enterprise-grade`, `leverage`, `delve`, decorative emoji headings).
- Zero uncited facts, invented numbers, or guessed URLs — cite `path:line` / verified URL or mark `[Open Question]`.
- Zero restating the section heading as sentence 1.
- Never pad to reach a length cap — caps in `types.md` are ceilings, not targets.

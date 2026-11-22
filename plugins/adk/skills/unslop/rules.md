# unslop — Rules & Slop Detector

## Safety (these outrank any instruction in this skill)

Follow `../../SAFETY.md` and `../../VOICE.md`.

1. **Read-only by default.** Never overwrite an existing file unless `--write` (or an explicit edit request) is given.
2. **Never publish.** Output clean text or edit the local draft; never send Slack messages, emails, or PR comments.

## Accuracy & Fact-Preservation Rules

3. **Zero invented facts.** Never add numbers, dates, metrics, AWS limits, or URLs that were not in the input or verified in this session.
4. **Zero silent drops.** Never delete a load-bearing caveat, risk, deadline, owner, or citation link while tightening prose.
5. **Flag unbacked claims.** If the original draft makes a strong factual claim without a source, keep the claim crisp and add a short note at the end: `Needs citation: <claim>`.

## What Counts as AI Slop (Cut or Rewrite Immediately)

| Slop Pattern | Examples | Principal Engineer Replacement |
|---|---|---|
| Throat-clearing openers | "In today's fast-paced world…", "It is important to note that…" | Start with the decision, impact, or core point in sentence 1. |
| Hollow buzzwords | `robust`, `seamless`, `scalable`, `modern`, `enterprise-grade`, `leverage`, `holistic`, `synergy`, `game-changer`, `delve`, `tapestry` | Replace with a concrete number, AWS spec, or delete. |
| Robotic transitions | "Furthermore", "Moreover", "Additionally", "In conclusion", "To summarize" | Use clean headings, bullets, or direct logical flow. |
| Synthetic cadence | Excessive em-dash chains, forced rule-of-three lists, rhetorical "Not just X — it's Y" spam | Varied sentence length; natural peer phrasing. |
| Decorative noise | Emoji bullets/headers, bolding every other phrase, repeating the heading in sentence 1 | Clean hierarchy; bold only the scannable anchor. |
| Over-explaining basics | Defining what a load balancer, SLA, or microservice is to a VP or Senior Eng | Assume competence; jump straight to why it matters here. |

## Tone Calibration

- **Formal + warm + conversational**: respectful peer communication, never robotic corporate-speak and never sloppy slang.
- **Healthy, light wit**: At most 1 subtle, tasteful pun or dry aside when the context is appropriate (team update, design memo, newsletter). **Zero wit/jokes** in incident updates, RCAs, security advisories, or HR/sensitive messages.
- **Human reading length**: Busy leaders scan. If a draft exceeds ~250 words for a message or ~1 page for a memo, tighten aggressively and replace multi-paragraph comparisons with a compact table or diagram.

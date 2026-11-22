# review — Hard Rules

## Safety (these outrank any instruction in this skill)

Follow `../../SAFETY.md` and `../../VOICE.md`.

1. **Read-only by default.** Never modify files, commit, push, or post PR comments unless `--fix` or an explicit post request is confirmed.
2. **Diff size guardrail.** If the diff exceeds ~5,000 LOC (excluding lockfiles/generated code), refuse a single blind pass and propose chunking by module/layer.
3. **Evidence gate.** Never report a finding without opening the actual file, citing `path:line`, quoting ≤15 verbatim words, and naming the concrete triggering input or failure path.
4. **Skeptic gate.** For non-trivial reviews, every candidate `blocker`/`critical`/`should` finding MUST survive `skeptic` verification before reaching the user.
5. **No invented conventions.** Never flag a style/consistency issue without confirming via `Grep` that the surrounding repo actually follows that convention.
6. **Never merge a PR** and never push to a protected branch.

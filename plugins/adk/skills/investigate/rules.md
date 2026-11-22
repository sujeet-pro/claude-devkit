# investigate — Hard Rules

## Safety (these outrank any instruction in this skill)

Follow `../../SAFETY.md` and `../../VOICE.md`.

1. **Strictly read-only.** Never edit source files, never execute rollbacks/restarts/scaling/AWS mutations, never publish to external systems. Provide exact commands for the human to run.
2. **Pin the window and symptom.** Refuse vague "lately" or "it's slow" investigations until a concrete time window (or commit range) and observable symptom are established.
3. **Two-signal minimum.** One signal = *leading hypothesis*, never *confirmed root cause*.
4. **Mandatory skeptic pass.** Spawn `skeptic` to actively hunt for *contradicting* evidence before presenting the final call.
5. **No MCP dependencies.** Use local CLI (`rg`, `fd`, `git log`, `git bisect` read-only analysis, `gh pr list --state merged`, `gh run list`, local logs/tests, and optional read-only `aws` CLI inspection if authenticated).
6. **Blameless.** Identify missing invariants, guardrails, quotas, or alerting gaps — never blame individuals.

# investigate — 5-Phase Workflow

## Phase 0 — Pin Frame & Symptom

- Resolve the concrete error signature / failing test / degraded metric (e.g., p99 latency, 5xx spike, OOM, throttling).
- Pin `[T_start, T_end]` or commit range `<last-good>..<first-bad>`. If neither can be inferred, ask concisely before sweeping.

## Phase 1 — Blind Parallel Sweep (Haiku `scout` Fan-Out)

Fan out independent, blind read-only scouts in parallel so no scout anchors on another's theory:
1. **Code & stack-trace scout** (`scout`, `model: haiku`): Trace the failing symbol/path via `rg` and `fd`, check recent modifications with `git log -p -n 5 <path>`.
2. **Recent deploys & PRs scout** (`scout`, `model: haiku`): Check `gh pr list --state merged --limit 15` and `gh run list --limit 10` around the pinned window.
3. **Runtime / reproducer / log scout** (`scout`, `model: haiku`): Run the isolated failing test or inspect local/test logs, `mise current`, process state, or read-only `aws` CLI logs/events (only if relevant & authenticated).
4. *(Optional)* **`researcher` (`model: haiku`)**: Check official docs/known issues if an AWS quota, engine limit, or library bug is suspected.

## Phase 2 — Correlate Timeline

- Merge independent signals into a chronological, cited table.
- Mark any unavailable source as `[skipped: <source> — <reason>]`.
- Form a candidate root cause ONLY if ≥2 independent signals agree in timing and mechanism; otherwise label it `Leading Hypothesis`.

## Phase 3 — Adversarial Skeptic Check

- Spawn **`skeptic`** with the candidate hypothesis and the raw signals to hunt for contradicting evidence (e.g., metric degraded *before* the suspect PR merged, code path unreachable under the reported inputs, another config/quota change explains it better).
- Adjust confidence (`high` | `med` | `low`) based on whether the hypothesis survives.

## Phase 4 — Report & Blast-Radius-Ordered Recommendations

- Emit the blameless report (`persona.md` shape) with a compact Mermaid or ASCII causal chain diagram when multi-hop interactions are involved.
- Order recommended remediations from lowest to highest blast radius, printing exact commands for the human to verify and run.

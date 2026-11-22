# implement — 5-Phase Workflow

## Phase 0 — Parallel Scout (Haiku Fan-Out)

Fan out independent `scout` (`model: haiku`) subagents in parallel:
1. **Requirement scout**: If a GitHub issue/PR URL or `#N` is referenced, fetch via `gh issue view` / `gh pr view`.
2. **Codebase map scout**: Locate target files, callers/consumers, shared types/interfaces, and existing tests using `rg` / `fd`.
3. **Tooling & convention scout**: Read `CLAUDE.md` / `AGENTS.md`, build/lint/test manifests (`package.json`, `pyproject.toml`, `go.mod`, `Makefile`), and recent `git log --oneline -n 10` for local style.
4. *(Optional)* **`researcher` (`model: haiku`)**: If implementing against a specific AWS SDK API, RFC, or external library contract, verify exact semantics and link official docs.

**Challenge early**: If scouting reveals existing code that already covers most of this, ask *"Found `<path:line>` — extend it or build separate?"*

## Phase 1 — Advise & Plan (Stop & Confirm unless `--act`)

- In `-i` mode, ask up to 3 high-leverage questions (scope, constraints, test depth). Otherwise state crisp assumptions.
- Present **2–4 concrete approaches** in a compact comparison table (trade-offs, blast radius, reversibility) and mark one recommended.
- Lay out the plan: goal, in/out scope, file-level change list, test cases (happy/boundary/error), risks + rollback, exact local gates to run.
- **Stop and confirm** before editing (unless `--act`).

## Phase 2 — Execute (Parallel Specialist Fan-Out)

For multi-file or non-trivial changes:
1. Spawn **`implementer`** to write minimal, anchored edits matching local idioms.
2. Spawn **`test-engineer`** (in parallel where independent, or immediately after interface settles) to add behavior-named red-to-green tests.
3. For trivial single-file edits, edit inline directly and state that you skipped subagent fan-out.

## Phase 3 — Validate & Adversarial Self-Review

1. Run the repo's own targeted gates: typecheck, lint, and relevant unit/integration tests. Any failure stops this phase until fixed.
2. For non-trivial diffs, run a fast **self-review pass** before reporting:
   - Spawn `code-reviewer` (correctness & edge cases) and `security-auditor` (if touching auth, input parsing, IAM/IaC, crypto, or deps) in parallel.
   - Pass any candidate finding through `skeptic` to avoid churn; fix real issues cleanly and re-run gates.

## Phase 4 — Risk-First Report

Output a crisp, visual summary:
- **Status**: `ready | needs-follow-up | blocked` + 1-sentence reason.
- **Changes table**: `File` | `Change & Why`.
- **Verification**: Exact commands executed and pass/fail counts.
- **Risks / Follow-ups** (first if any exist).
- **Next steps**: Suggest branch/commit/PR (`gh pr create` — only after explicit confirmation) or `/adk:review`.

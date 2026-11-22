# review — 5-Phase Workflow

## Phase 0 — Gather & Scout (Haiku Fan-Out)

1. Resolve the diff:
   - Unstaged: `git diff`
   - Staged (`--staged`): `git diff --cached`
   - Branch (`--branch <target>`): `git diff $(git merge-base HEAD <target>)...HEAD`
   - GitHub PR URL: `gh pr view <url> --json title,body,author,baseRefName,headRefName,files,comments,reviews` + `gh pr diff <url>`
2. Fan out `scout` (`model: haiku`) subagents in parallel to inspect repo conventions (`CLAUDE.md`, `AGENTS.md`, lint/test config) and key callers/tests touched by the diff.

## Phase 1 — Scope & Dispatch

- If the diff is trivial (≤150 LOC, single concern), review inline one dimension at a time and note that parallel fan-out was skipped.
- For non-trivial diffs, select applicable dimensions: `correctness`, `security`, `tests`, `performance`, `observability/ops`, `readability/consistency`. Skip inapplicable dimensions explicitly (e.g., skip `performance` on a docs-only diff).
- In `-i` mode, confirm severity bar and dimensions first.

## Phase 2 — Parallel Dimension Review + Adversarial Skeptic

1. **Fan out in parallel** — one subagent per applicable dimension:
   - `code-reviewer` for `correctness`, `performance`, `observability/ops`, `readability/consistency`
   - `security-auditor` for `security` (including AWS IAM/IaC boundaries if present)
   - `test-engineer` (review mode) for `tests`
2. **Adversarial verification**: Pass all candidate findings to `skeptic` (in parallel by batch or finding) to actively try to refute them (check callers, guards, type system, line accuracy, false-positive edge cases). Drop any `REFUTED` finding; apply any `DOWNGRADE`.
3. **Deduplicate & rank** survivors strictly by severity (`blocker` -> `critical` -> `should` -> `may` -> `nit`).

## Phase 3 — Quote & Duplicate Verification

- Verify every surviving finding's `path:line` and verbatim quote against the actual files.
- For PR diffs, drop any finding already raised and resolved in existing PR comments unless regressed.

## Phase 4 — Report (and Optional `--fix`)

- Emit the findings-first report (`persona.md` shape).
- **Default**: Stop here; zero mutations.
- **`-i`**: Walk findings with the user to accept/reject/edit.
- **`--fix`**: Only after explicit confirmation of accepted findings, hand them to `implementer`, run repo gates, and confirm before any `git push`.

# pr-review — 7-Phase Workflow

## Phase 0 — Parse & Auth

1. Resolve `<owner>/<repo>` and `<number>` from the GitHub PR URL or `#<number>` in the current repo.
2. Verify `gh auth status`. If unauthenticated, stop and ask the user to run `gh auth login`.

## Phase 1 — Detached Read-Only SSH Worktree

Use scratch directory `SCRATCH="${TMPDIR:-/tmp}/adk-pr-review/<owner>-<repo>-<n>"`:
1. If `<SCRATCH>/repo` does not exist, clone via SSH: `git clone git@github.com:<owner>/<repo>.git "$SCRATCH/repo"`.
2. Fetch PR metadata (`headRefOid`) via `gh pr view`.
3. Fetch PR head cleanly without mutating branches: `git -C "$SCRATCH/repo" fetch origin "pull/<n>/head"`.
4. Create a detached read-only worktree: `git -C "$SCRATCH/repo" worktree add --detach "$SCRATCH/wt" <head-sha>`.

## Phase 2 — Parallel Context Gather (Haiku `scout`)

Fan out `scout` (`model: haiku`) subagents in parallel:
1. **PR metadata & diff**: `gh pr view <url> --json title,body,author,baseRefName,headRefName,headRefOid,additions,deletions,files,labels,reviews,comments` and `gh pr diff <url>`.
2. **Review threads**: `gh api graphql` for inline review threads (`id`, `isResolved`, `path`, `line`, `comments`).
3. **Linked GitHub issues & repo conventions**: Fetch any linked `#issue` via `gh issue view` (one hop) and inspect `CLAUDE.md`, `AGENTS.md`, and lint/test configs inside `"$SCRATCH/wt"`.

## Phase 3 — Parallel Dimension Review + Adversarial Skeptic

1. **Fan out one subagent per applicable dimension** (`dimensions.md`) with the diff and `"$SCRATCH/wt"` path for cross-file inspection.
2. **Adversarial verification**: Pass candidate findings to `skeptic` against `"$SCRATCH/wt"` to refute false positives, check upstream guards, and verify exact `path:line` quotes.
3. **Deduplicate & rank** surviving findings by severity.

## Phase 4 — Classify Existing Threads

Re-check every pre-existing review thread against `"$SCRATCH/wt"` per `comment-resolution.md` (`resolve` / `reopen` / `leave-open` / `no-action`).

## Phase 5 — Triage

- **Default**: Present the full review summary, surviving findings, and thread actions cleanly.
- **`-i` (interactive)**: Walk through each finding with the user (`accept` / `reject` / `edit`) before posting.

## Phase 6 — Confirm, Post (unless `--no-post`) & Report

1. Determine review event: `REQUEST_CHANGES` if any surviving `blocker`/`critical` or reopened thread exists; `APPROVE` if zero blockers/criticals/reopens; otherwise `COMMENT`.
2. If `--no-post`: output the complete structured review report (and optionally save locally) and stop.
3. Otherwise, ask a crisp one-line confirmation (*"Ready to post `<EVENT>` with N inline comments and M thread actions on `<pr-url>` — proceed?"*). On confirmation, post via `gh api` / `gh pr review` / `gh pr comment`.
4. Clean up the scratch worktree (`git -C "$SCRATCH/repo" worktree remove "$SCRATCH/wt"`) when done and print the final one-page report with the PR URL. **Never merge.**

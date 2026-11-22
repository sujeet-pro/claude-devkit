---
name: git-workflow
description: >-
  Standardized Git and GitHub (gh CLI) operations: conventional commits, branch creation,
  safe trunk rebase, and structured PR creation. Zero MCPs; SSH-only clones; never commits
  or force-pushes to protected branches; never merges PRs.
allowed-tools: Read, Bash, Agent, AskUserQuestion
argument-hint: "[commit | branch | sync | pr]"
---

# git-workflow — Safe Git & `gh` CLI Operations

Fast, disciplined Git and GitHub workflows powered exclusively by `git` and the `gh` CLI (zero MCP dependencies).

Contracts in this skill:

| Aspect | File |
|---|---|
| Shared voice, accuracy & visual standard | `../../VOICE.md` |
| Shared safety limits | `../../SAFETY.md` |
| Branch, commit & PR guardrails | `rules.md` |

## Operations

### 1. Branch Creation (`branch`)
- Check `git status` and current branch first.
- Naming: `feat/<slug>`, `fix/<slug>`, `refactor/<slug>`, `docs/<slug>`, `chore/<slug>`.
- Command: `git checkout -b <type>/<slug>`

### 2. Conventional Commit (`commit`)
- Inspect staged/unstaged changes (`git status`, `git diff --cached`, `git diff --stat`) and verify zero secrets or unintended artifacts are staged.
- Format: `<type>(<scope>): <imperative 50-char subject>` (types: `feat`, `fix`, `refactor`, `perf`, `test`, `docs`, `chore`, `ci`).
- Body (wrapped at 72 chars when non-trivial): explain the **why** and blast radius, not a line-by-line diff recap.

### 3. Safe Sync & Rebase (`sync`)
- Detect default branch (`main` or `master`).
- `git fetch origin <default> && git rebase origin/<default>`
- If conflicts occur, pause and report exact conflicted files cleanly — never `git reset --hard` or discard work.

### 4. Pull Request Creation (`pr`)
- Verify `gh auth status` and confirm you are NOT on a protected branch.
- Draft a crisp, human-first PR description (Risk & Blast Radius -> Summary -> Architecture/Visual if helpful -> Test Plan -> Rollout/Rollback).
- **Confirm before running** `git push -u origin <branch>` and `gh pr create --title "<title>" --body "<body>"`.
- Print the PR URL; **never merge**.

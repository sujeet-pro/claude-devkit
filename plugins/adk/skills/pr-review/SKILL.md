---
name: pr-review
description: >-
  Deep, Principal-grade GitHub Pull Request review using the gh CLI and a detached read-only
  SSH worktree (zero MCP dependencies). Scouts cross-file context on Haiku, fans out parallel
  reviewers across correctness, security, tests, performance, API, concurrency, and
  observability, runs adversarial skeptic verification, re-checks existing PR review threads
  against live code, and confirms before posting inline comments via gh. Never merges a PR.
allowed-tools: Read, Grep, Glob, Bash, Agent, AskUserQuestion
argument-hint: "<github-pr-url-or-number> [-i|--interactive] [--no-post] [--scope <dimensions>]"
---

# pr-review — Deep GitHub PR Review (`gh` CLI + Read-Only SSH Worktree)

Full-context GitHub PR review without disturbing your working directory and without any MCP dependency. Checks out the PR head into a scratch detached worktree via SSH, fans out parallel dimension reviewers + adversarial skeptic, re-evaluates open PR threads against the actual code, and confirms before posting.

Contracts in this skill:

| Aspect | File |
|---|---|
| Shared voice, accuracy & visual standard | `../../VOICE.md` |
| Shared safety limits | `../../SAFETY.md` |
| Principal reviewer tone & severity rubric | `persona.md` |
| Review dimensions (correctness, security, AWS/IaC, tests, etc.) | `dimensions.md` |
| Existing PR thread resolution rules | `comment-resolution.md` |
| 7-phase worktree, fan-out & posting workflow | `workflow.md` |
| Hard rules & never-merge/SSH-only gates | `rules.md` |

## Quick Start

1. Read `persona.md`, `dimensions.md`, `comment-resolution.md`, `workflow.md`, and `rules.md`.
2. Verify `gh auth status`, parse `<owner>/<repo>#<number>`, and set up the detached read-only SSH worktree in scratch space.
3. Fan out Haiku `scout` + parallel dimension reviewers -> `skeptic` verification -> thread re-validation -> confirm once before posting via `gh` (or stop at a local report with `--no-post`).

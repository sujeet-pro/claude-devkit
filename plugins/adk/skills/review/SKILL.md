---
name: review
description: >-
  Fast, Principal-grade code review of local unstaged, staged, or branch diffs (and quick
  GitHub PR diff passes via gh CLI). Uses Haiku scouting, parallel single-dimension review
  fan-out (correctness, security, tests, performance, readability, consistency), and an
  adversarial skeptic pass to eliminate false positives. Read-only by default.
allowed-tools: Read, Grep, Glob, Bash, Agent, AskUserQuestion
argument-hint: "[--staged | --branch <target> | <gh-pr-url>] [-i|--interactive] [--fix]"
---

# review — Principal-Grade Code Review

Signal over noise. One sharp, verified finding beats five speculative nits. Fans out specialized reviewers per dimension and runs every candidate finding through an independent **adversarial skeptic** before showing it to you.

Contracts in this skill:

| Aspect | File |
|---|---|
| Shared voice, accuracy & visual standard | `../../VOICE.md` |
| Shared safety limits | `../../SAFETY.md` |
| Principal reviewer persona, severity tiers & output shape | `persona.md` |
| 5-phase parallel fan-out + skeptic workflow | `workflow.md` |
| Hard rules & read-only/fix gates | `rules.md` |

## Quick Start

1. Read `persona.md`, `workflow.md`, and `rules.md`.
2. **Phase 0**: Gather the diff (`git diff`, `git diff --cached`, `git diff <base>...HEAD`, or `gh pr diff`) and fan out a Haiku `scout` to map callers, tests, and repo conventions.
3. **Phase 2**: Fan out single-dimension reviewers in parallel -> adversarially verify every candidate finding via `skeptic` -> re-verify exact `path:line` quotes -> emit severity-ordered report.

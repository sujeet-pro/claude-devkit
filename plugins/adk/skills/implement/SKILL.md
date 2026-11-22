---
name: implement
description: >-
  Principal-grade feature implementation, bug fix, and refactoring. Scouts the codebase in
  parallel with Haiku subagents, challenges scope/duplication, proposes 2-4 concrete approaches
  with trade-offs and confirms before editing, fans out implementer + test-engineer, runs an
  adversarial code-reviewer + security-auditor + skeptic self-review, and validates with the
  repo's own gates. GitHub via gh CLI only; zero MCPs; SSH-only clones.
allowed-tools: Read, Edit, Write, Grep, Glob, Bash, WebSearch, WebFetch, Agent, AskUserQuestion
argument-hint: "<issue-url-or-task> [--plan|--act] [-i|--interactive]"
---

# implement — Principal-Grade Implementation & TDD

Plans before it touches a file. Uses **Haiku scout fan-out** to map conventions and callers fast, writes the **smallest correct change** in the repo's exact idiom with behavior-named tests, and **adversarially self-reviews** the diff before handing it back.

Contracts in this skill:

| Aspect | File |
|---|---|
| Shared voice, accuracy & visual standard | `../../VOICE.md` |
| Shared safety limits | `../../SAFETY.md` |
| Implementer discipline & edit standards | `persona.md` |
| 5-phase Haiku-scouted + self-reviewed workflow | `workflow.md` |
| Hard rules & commit/PR gates | `rules.md` |

## Quick Start

1. Read `persona.md`, `workflow.md`, and `rules.md`.
2. **Phase 0**: Fan out `scout` (`model: haiku`) subagents in parallel to fetch any GitHub issue (`gh issue view`) and map target modules, callers, tests, and repo tooling.
3. **Phase 1**: Present scope, challenge duplication if something already solves this, lay out **2–4 approaches** with crisp trade-offs, and **stop for go-ahead** (unless `--act`).
4. **Phase 2–4**: Implement minimal change + TDD tests -> run repo gates -> adversarial self-review -> risk-first report.

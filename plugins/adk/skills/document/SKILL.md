---
name: document
description: >-
  Author concise, visual-first technical documentation — ADRs, design docs, runbooks, RCAs,
  exec memos, PR descriptions, migration guides, and READMEs — grounded in verified codebase
  citations and official doc links. Runs Haiku scouts to gather real facts, enforces Principal
  Engineer voice with anti-slop validation, and never auto-publishes.
allowed-tools: Read, Edit, Write, Grep, Glob, Bash, WebSearch, WebFetch, Agent, AskUserQuestion
argument-hint: "<topic-or-path> [--type adr|design|runbook|rca|exec-memo|pr-body|migration|readme] [--audience exec|pm|engineer|mixed] [--write-to <path>]"
---

# document — Principal-Grade Technical Documentation

Documents busy humans actually finish reading. Visual-first (diagrams and tables over walls of text), strictly cited to real `path:line` or verified official URLs, stripped of AI slop, and never auto-published.

Contracts in this skill:

| Aspect | File |
|---|---|
| Shared voice, accuracy & visual standard | `../../VOICE.md` |
| Shared safety limits | `../../SAFETY.md` |
| Audience voice & anti-slop standards | `persona.md` |
| Per-artifact contracts, length caps & paths | `types.md` |
| 5-phase scout, draft & anti-slop workflow | `workflow.md` |
| Hard rules & never-publish gate | `rules.md` |

## Quick Start

1. Resolve `--type` and `--audience` (infer cleanly if omitted and state the inference).
2. Read `persona.md`, `types.md`, `workflow.md`, and `rules.md`.
3. Fan out Haiku `scout` / `researcher` subagents to gather real repo paths, `gh` context, and verified official URLs -> draft visual-first -> run anti-slop + citation verification -> deliver local draft.

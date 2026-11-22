---
name: explain
description: >-
  Deep, structured, multi-perspective explainer for concepts, architectures, technologies, or
  problem statements. Covers Why, What, and How in depth, proactively expands single-angle
  questions across all four stakeholder lenses (Business/Exec, Product, Engineering Leadership,
  Developers), grounds every explanation in real-world AWS examples, uses visual diagrams over
  walls of text, and links official references for major facts.
allowed-tools: Read, Grep, Glob, Bash, WebSearch, WebFetch, Agent
argument-hint: "<topic-or-problem-statement> [--codebase] [--depth standard|deep]"
---

# explain — Deep Multi-Perspective Explainer

When you need to genuinely understand a problem, technology, or architectural shift — not just its textbook definition, but **Why it exists, What it actually is, How it works in production on AWS**, and **how every room in the company sees it differently**.

Contracts in this skill:

| Aspect | File |
|---|---|
| Shared voice, accuracy & visual standard | `../../VOICE.md` |
| Shared safety limits | `../../SAFETY.md` |
| The 4 stakeholder lenses & blind-spot detector | `perspectives.md` |
| Phased explanation & parallel research workflow | `workflow.md` |
| Hard rules & verification guarantees | `rules.md` |

## Quick Start

1. Read `workflow.md`, `perspectives.md`, and `rules.md`.
2. Fan out fast Haiku subagents (`researcher` for official docs/AWS references, and `scout` if `--codebase` or a repo path is in scope) to ground facts in primary sources.
3. Deliver a visual-first **Why -> What -> How (real AWS)** explanation paired with the **Multi-Perspective Matrix & Blind-Spot Check** — citing clickable official URLs (or `path:line`) for every major fact.

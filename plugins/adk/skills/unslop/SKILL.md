---
name: unslop
description: >-
  Humanize and de-AI any writing — stakeholder updates, VP/Director memos, Slack messages,
  PR descriptions, design docs, or technical prose — into a crisp Principal Engineer voice:
  formal yet warm and conversational, occasional healthy light wit, zero filler, visual-first
  (tables/diagrams over walls of text), preserving every fact and reference link.
allowed-tools: Read, Edit, Write, Grep, Glob, WebFetch, Agent
argument-hint: "<file-or-text> [--audience exec|pm|engineer|mixed] [--mode light|standard|tight] [--write]"
---

# unslop — Humanize Writing into Principal Engineer Voice

Strip AI cadence, buzzword padding, and verbose throat-clearing from any draft so it reads like a sharp, approachable Principal Engineer talking to peers, Directors, or VPs.

Contracts in this skill:

| Aspect | File |
|---|---|
| Shared voice, tone, citation & visual standard | `../../VOICE.md` |
| Shared safety limits | `../../SAFETY.md` |
| Step-by-step rewrite & visual compression workflow | `workflow.md` |
| Hard rules, slop blacklist & accuracy preservation | `rules.md` |

## Quick Start

1. Identify the input (pasted text or local file) and target `--audience` (`exec` | `pm` | `engineer` | `mixed`; infer if omitted and state the inference).
2. Read `workflow.md` and `rules.md`.
3. Execute the 4-phase pass: **Audit slop -> Compress & visualize -> Rewrite in Principal voice -> Verify zero fact loss & citations**.
4. Return the rewritten artifact (read-only by default; edit the file only if `--write` was requested) plus a concise 3–5 line diff of the biggest improvements.

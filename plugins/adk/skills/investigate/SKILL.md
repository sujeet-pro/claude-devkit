---
name: investigate
description: >-
  Methodical, strictly read-only root cause analysis and debugging. Pins the time window and
  symptom metric, fans out blind parallel Haiku scouts across codebase, git history, recent
  GitHub PRs/deploys via gh CLI, local logs, and read-only AWS CLI signals, requires >=2
  independent signals before declaring root cause, and tests the hypothesis with an adversarial
  skeptic. Recommends remediation by blast radius without executing mutations.
allowed-tools: Read, Grep, Glob, Bash, WebFetch, Agent, AskUserQuestion
argument-hint: "<symptom-or-error> [--window <T_start..T_end>] [--service <name>]"
---

# investigate — Methodical Root Cause Analysis (Read-Only)

Diagnose bugs, regressions, performance cliffs, and AWS operational incidents through blind multi-signal correlation and adversarial falsification — never confirmation bias.

Contracts in this skill:

| Aspect | File |
|---|---|
| Shared voice, accuracy & visual standard | `../../VOICE.md` |
| Shared safety limits | `../../SAFETY.md` |
| Blameless investigator persona & confidence anchors | `persona.md` |
| 5-phase pinned-window + blind fan-out + skeptic workflow | `workflow.md` |
| Hard rules & read-only/two-signal gates | `rules.md` |

## Quick Start

1. Read `persona.md`, `workflow.md`, and `rules.md`.
2. Pin the concrete symptom metric and time window `[T_start, T_end]` first.
3. Fan out blind parallel scouts (`scout` on Haiku + `investigator`) across independent sources -> build timeline -> require ≥2 independent signals -> run `skeptic` to hunt for contradicting evidence -> report blast-radius-ordered recommendations.

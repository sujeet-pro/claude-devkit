---
name: diagram
description: >-
  Generate clear, light-and-dark readable Mermaid and ASCII architecture, AWS topology,
  sequence, state-machine, data-flow, and entity-relationship diagrams. Replaces walls of
  prose with high-signal visuals (<=15 nodes per view), grounded in real repo code or AWS
  services. Read-only by default.
allowed-tools: Read, Grep, Glob, Bash, Agent
argument-hint: "<system-flow-or-path> [--type arch|aws|sequence|state|erd] [--format mermaid|ascii]"
---

# diagram — Visual-First Architecture & Flow Diagrams

A clean diagram replaces three paragraphs of prose. Produces crisp, light/dark-readable **Mermaid** (for GitHub, JetBrains IDEs, docs) and **ASCII** (for terminal/Slack) diagrams grounded in real code or real AWS services.

Contracts in this skill:

| Aspect | File |
|---|---|
| Shared voice, accuracy & visual standard | `../../VOICE.md` |
| Shared safety limits | `../../SAFETY.md` |
| Diagram sizing, readability & AWS naming rules | `rules.md` |
| Scout-and-render workflow | `workflow.md` |

## Quick Start

1. Read `rules.md` and `workflow.md`.
2. If diagramming an existing codebase, fan out a Haiku `scout` to verify real module/service/AWS boundaries before drawing.
3. Keep each diagram ≤15 nodes, ensure light & dark theme readability, and split large systems into focused views (Context -> AWS Topology -> Critical Sequence -> Failure Path).

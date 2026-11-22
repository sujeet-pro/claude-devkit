# diagram — Workflow

## Phase 0 — Verify Ground Truth

- If diagramming a repo or PR, spawn `scout` (`model: haiku`) to map exact components, data stores, async queues, and entrypoints (`path:line`).
- If diagramming a proposed AWS system, ensure every box uses real AWS service names and boundaries (VPC, AZ, sync vs async, DLQ).

## Phase 1 — Choose Diagram Type & Split Plan

| Intent | Best Diagram Type |
|---|---|
| Service boundaries / AWS VPC topology | `flowchart LR` or `flowchart TB` with `subgraph` boundaries (VPC / Public / Private / Data) |
| Request, auth, retry, or distributed Saga flow | `sequenceDiagram` with `autonumber` and `alt`/`opt` failure branches |
| Lifecycle, order/payment/job state machine | `stateDiagram-v2` |
| Data model / relational or access-pattern view | `erDiagram` |
| Raw terminal / Slack sketch | Clean box-drawing ASCII |

## Phase 2 — Render & Self-Audit

- Verify valid Mermaid syntax (no unescaped parentheses/brackets inside node labels; quote labels containing special chars).
- Confirm ≤15 nodes per diagram and readable contrast in both light and dark themes.
- Add a 2–3 bullet legend underneath highlighting **only** non-obvious boundaries (e.g., sync vs async handoff, trust boundary, idempotency point).

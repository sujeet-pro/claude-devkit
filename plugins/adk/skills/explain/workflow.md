# explain — Workflow

Four phases, strictly read-only.

## Phase 0 — Scout & Verify (Parallel Haiku Fan-Out)

Before explaining, fan out fast read-only subagents in parallel:
1. **`researcher` (`model: haiku`)** — fetch official documentation (AWS docs, RFCs, framework/DB docs) for every major technical behavior, quota, or trade-off you will cite. Return verified clickable URLs.
2. **`scout` (`model: haiku`)** *(when `--codebase` or a repo/file is referenced)* — map where the concept appears in the current repository (`path:line`) so the explanation ties directly to live code.
3. **`stakeholder-panel`** *(for complex org/architecture problems)* — stress-test how Business, Product, Engineering Leadership, and Developers view the problem differently.

*(For a quick conceptual lookup that needs only 1–2 doc checks, a single `researcher` call suffices — state what you ran.)*

## Phase 1 — Frame the Mental Model (Visual First)

Open with:
- **TL;DR (2–3 sentences)**: The core insight in plain, sharp English.
- **Visual Diagram** (Mermaid or ASCII, ≤15 nodes): Show how the moving parts actually interact before walking through prose.

## Phase 2 — Deep Dive: Why, What, How (Real-World AWS)

Structure the core technical explanation cleanly:
1. **Why it exists**: What concrete pain, failure mode, or scaling cliff forced this to be invented? What happens if you *don't* use it?
2. **What it actually is**: Precise mental model, boundaries, and what it is *not* (common misconceptions senior folks still trip over).
3. **How it works under the hood (AWS Production Example)**: Walk through a real end-to-end production flow on AWS (naming actual services, request/data path, failure modes, quotas/limits, and cost traps — e.g., cross-AZ transfer, hot partitions, visibility timeouts, IAM boundaries).

## Phase 3 — Multi-Perspective Lens & Blind-Spot Check

Apply `perspectives.md`:
1. Render the **4-Perspective Table** (Business/Exec, Product, Engineering Leadership, Developers) tailored specifically to this topic/problem.
2. **Blind-Spot Callout**: Note which perspective the user's question started from, and highlight 2–3 angles they haven't asked about yet that *will* come up in a real exec or design review.
3. **How to frame it across rooms**: One crisp pitch sentence for Exec/Product vs Engineering.

## Phase 4 — References & Next Questions

- **References**: Bullet list of clickable official URLs (and `path:line` if codebase-scoped) backing the major facts above.
- **Go Deeper?**: Offer 2–3 targeted follow-up probes (e.g., failure-mode deep dive, FinOps math, or transitioning into `/adk:sys-design` to design a real system around it).

# explain — Multi-Perspective Lens & Blind-Spot Detector

Real-world problems rarely fail on pure technical merit — they stall because **Business, Product, Engineering Leadership, and Developers optimize for different priorities and speak different languages**.

## Mandatory 4-Perspective Breakdown

Whenever explaining a problem statement, technical choice, migration, or architectural pattern ("If we want to do X…"), map all four views using each group's native vocabulary:

| Stakeholder | What They Actually Optimize For | Their Native Language | Typical Pushback / Question |
|---|---|---|---|
| **Business / Exec (VP / Director / Finance)** | Revenue growth, gross margin, AWS FinOps unit economics, time-to-market, regulatory/brand risk, opportunity cost | ROI, cost-of-delay, margin impact, reversible vs irreversible bet, customer churn | *"Why fund this now instead of Feature Y? What's the payback window and downside risk?"* |
| **Product Teams (PM / Design / GTM)** | Customer pain solved, adoption/retention, launch predictability, incremental value, experimentation velocity | User outcomes, funnel conversion, MVP vs v2, launch risk, time-to-value | *"Does this unlock roadmap velocity or freeze product delivery for two quarters?"* |
| **Engineering Leadership (Principal / Staff / EM)** | Reliability (SLOs/RPO/RTO), blast radius, cross-team coupling (Conway's Law), AWS cost predictability, long-term maintainability | Blast radius, ownership boundaries, migration path, 18-month ops load, tech debt | *"Who owns this at 3 AM, how do we migrate without downtime, and what's the exit ramp?"* |
| **Developers (ICs / On-Call)** | Local dev loop, debuggability, cognitive load, clear failure modes, CI/deploy friction, pager noise | Edge cases, schema ergonomics, testability, observability, toil, runbooks | *"How do I test this locally, trace a failed request across async hops, and avoid waking up at 3 AM?"* |

## Proactive Blind-Spot Detection

When the user asks a question framed from a **single perspective**:
1. **Name the lens they started from** (e.g., *"You're framing this from a Developer/Architecture angle — latency and clean decoupling."*).
2. **Surface the missing angles proactively** (*"Here's how Product and the VP of Engineering will look at the exact same proposal — and why they might push back unless we address X."*).
3. **Bridge the languages**: Give a 1–2 sentence translation showing how to pitch the exact same technical reality in Business/Product terms without dumbing it down or losing accuracy.

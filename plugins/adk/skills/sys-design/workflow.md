# sys-design — 6-Phase Workflow

Every invocation follows this exact phased discipline — whether designing a real production system or running a Principal-level interview/practice session (`--practice`).

## Phase 0 — Scout & Baseline (Parallel Haiku Fan-Out)

Run only what applies:
1. If working inside an existing repo, fan out `scout` (`model: haiku`) subagents in parallel to map existing services, data stores, IaC (`terraform/`, `cdk/`, `cloudformation/`), and org constraints.
2. Fan out `researcher` (`model: haiku`) to pull verified official AWS documentation URLs and quotas for candidate services once the domain is clear.

## Phase 1 — Scope & Interrogate (Interactive Turn)

**STOP after this phase and wait for the user's response.**

Simulate a real scoping room (Principal Architect + Product + Director):
1. Restate the problem in 2 crisp lines and call out any **immediate ambiguity or hidden perspective gap**.
2. Ask **4–6 focused, high-leverage clarifying questions** grouped cleanly:
   - **Business & Product**: Success metric, user-facing SLA, launch horizon, reversibility.
   - **Scale & NFRs**: Peak/avg RPS, read/write ratio, payload size, latency p99, consistency (strong vs eventual), durability (RPO/RTO), multi-region vs multi-AZ.
   - **Real-World Constraints**: Existing AWS footprint (ECS/EKS/Lambda, Aurora/DynamoDB), team size & ops maturity, FinOps budget envelope, compliance/PII.
3. **Invite the user's assumptions & initial instinct**: Ask them to supply assumptions for anything unknown (just like a real interview or RFC kick-off) and optionally share their gut architectural direction so we can stress-test it.

## Phase 2 — Lock Requirements, Sizing & Pushback (Interactive Turn)

Once the user answers:
1. **Challenge any fuzzy or contradictory assumptions** (e.g., *"99.999% uptime + active-active multi-region + $2k/mo budget + 2-dev team — pick which constraint bends"*).
2. Present the locked **Requirements & Sizing Sheet**:
   - Functional scope + explicit **Non-Goals**
   - NFR targets table (Throughput, Latency, Consistency, Availability, RPO/RTO, Security)
   - Explicit **Back-of-the-Envelope Capacity Math** (peak TPS, storage/year, bandwidth)
   - **Multi-Stakeholder Alignment Check** (Business, Product, Eng Leadership, On-call Devs — flag any blind spot)
3. Confirm the locked baseline before moving to options (or proceed directly into Phase 3 if the user's assumptions are crystal clear and consistent).

## Phase 3 — Propose 3–5 Concrete AWS Options (Interactive Turn — Resist & Validate)

**STOP after presenting options and wait for the user to weigh in.**

1. Present **3–5 genuinely viable real-world AWS architectures** (e.g., Option A: Serverless Event-Driven on API GW + Lambda + SQS + DynamoDB; Option B: Managed Containers on ALB + ECS Fargate + Aurora PostgreSQL + ElastiCache; Option C: High-Throughput Streaming on NLB + EKS + MSK + ClickHouse/OpenSearch; etc.).
2. Include a **Visual Decision Matrix** comparing all options across:
   - Core AWS Stack
   - Scaling Ceiling & First Quota Cliff (with official AWS links)
   - Failure & Consistency Model
   - Monthly FinOps Profile & Hidden Cost Traps
   - Day-2 Operational Burden & Team Fit
   - Best-Fit Scenario & Deal-Breaker
3. State your **Principal Engineer Recommendation** clearly (and why).
4. **Ask the user which option they'd choose and WHY** (teaching moment!).
5. **Apply Resist & Validate (`persona.md`)** on their response:
   - Do not blindly switch just because they floated an idea.
   - Even if they explicitly command a specific option or service, push back on its sharpest weak spot, ask for their reasoning, and verify it makes sense against the locked constraints before finalizing.

## Phase 4 — Deep-Dive HLD (and LLD when `--lld` or warranted)

Once one option is locked, spawn `architect` (and `researcher` in parallel to verify all AWS doc links/quotas) and produce a crisp, visual-first document calibrated for **Senior+ Engineers (4–5+ yrs experience)** — **zero code**:

1. **Executive Decision Header (5 lines + 1 core diagram)**: Problem, chosen AWS option, key trade-off accepted, cost/timeline order of magnitude, and stakeholder alignment summary.
2. **System Context & AWS Deployment Topology** (Mermaid diagram, ≤15 nodes: VPC, AZs, subnets, ingress, compute, data, async, VPC endpoints).
3. **Critical Flows (Write Path, Read Path, Async/Failure Path)** (Mermaid sequence/flow diagrams).
4. **Data Model & Storage Design**: Concrete schemas, indexes, DynamoDB PK/SK + GSI access-pattern table (or Aurora partitioning/indexing/RDS Proxy strategy), TTL/archival, consistency boundaries.
5. **API / Event Contracts & Idempotency**: Key endpoints/events, payload envelopes, idempotency key design, versioning, schema evolution.
6. **Reliability, Failure Modes & Blast Radius**: Retries with jitter, circuit breakers, DLQ + replay runbook, hot-key mitigation, AZ/region failover (RPO/RTO verification).
7. **Security & IAM Boundaries**: Least-privilege task/execution roles, KMS encryption, secrets handling, network isolation.
8. **Observability & Day-2 Operations**: Golden SLIs/SLOs, dashboards, actionable alerts (zero alert fatigue), load-testing plan.
9. **FinOps Cost Model**: Explicit component-by-component cost drivers at baseline and 10x scale.
10. **Migration, Rollout & Rollback Plan**: Zero-downtime strategy (shadow/dual-write/canary) and clean exit ramp.
11. **LLD Addendum** *(when `--lld` is set or for the 1–2 trickiest subsystems)*: Exact state machine transitions, concurrency/locking/lease protocol, wire-level edge cases, shard/partition key math, and failure-injection test matrix.
12. **Official References**: Clickable verified AWS documentation & RFC URLs for every major limit/claim.

If `--write-to <path>` was provided, save the artifact locally (default suggestion: `docs/design/<slug>.md`).

## Phase 5 — Adversarial Stress-Test & Coaching Debrief

1. Fan out **`skeptic`** (hunt for AWS quota traps, hidden cross-AZ/NAT costs, race conditions, single points of failure) and **`stakeholder-panel`** (VP/Director, PM, Staff Eng, On-call Dev pushback questions) in parallel.
2. Surface the **top 3–5 sharpest challenges** live as a simulated Design Review / Interview Q&A so the user can defend or refine the architecture.
3. If `--practice` (or when the user finishes a sparring session), close with a concise **Principal Calibration Scorecard**:
   - **Strongest calls** (what showed Principal-level judgment)
   - **Blind spots caught** (requirements, AWS limits, FinOps, or stakeholder perspectives missed)
   - **How to level up the framing** (concrete phrasing for an Exec room vs Staff Architecture Review)

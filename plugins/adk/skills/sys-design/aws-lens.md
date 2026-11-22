# sys-design — Real-World AWS Production Lens

> No abstract "Message Queue", "Relational DB", or "Compute Layer" diagrams. Every design must name concrete AWS services, real quotas, operational realities, and FinOps cost drivers — verified via `researcher` against official AWS documentation.

## 1. Concrete AWS Building Blocks (Prefer Production Defaults)

| Layer | Real AWS Options to Weigh | Key Real-World Decision Axes |
|---|---|---|
| **Edge & Ingress** | CloudFront, WAF, Route 53, API Gateway (HTTP vs REST), ALB, NLB, Global Accelerator | Payload limits (API GW 10 MB / 29s timeout), WebSockets, mTLS, cost per million reqs vs ALB LCU |
| **Compute** | ECS on Fargate / EC2, EKS, AWS Lambda, App Runner, Step Functions | Cold starts, 15-min Lambda cap, concurrency quotas, steady-state vs spiky FinOps crossover, team K8s ops tax |
| **Async & Streaming** | SQS (Standard vs FIFO), SNS, EventBridge, Kinesis Data Streams, Amazon MSK | Ordering, replay window, fan-out, FIFO 300/3,000+ msg/s high-throughput mode, poison-pill DLQ & redrive, MSK broker ops |
| **Transactional & NoSQL Data** | Aurora PostgreSQL/MySQL (Provisioned / Serverless v2 / Global DB), RDS, DynamoDB (On-Demand vs Provisioned, Global Tables, Streams) | Access patterns, ACID vs single-table, partition hot keys (10 GB / 1K WCU / 3K RCU), failover time, connection pooling (RDS Proxy) |
| **Caching & Search** | ElastiCache (Valkey/Redis, Serverless vs Node-based), DAX, OpenSearch Service | Eviction, stampede/thundering herd, multi-AZ failover, cluster resizing, OpenSearch shard/JVM ops overhead |
| **Object & Analytics** | S3 (Standard/Intelligent-Tiering/Express One Zone), Glue, Athena, Redshift, EMR, Firehose | Lifecycle policies, prefix throughput (3,500 PUT / 5,500 GET per prefix), S3 strong read-after-write consistency |
| **Security & Secrets** | IAM Roles (IRSA / ECS Task Roles), KMS (CMK), Secrets Manager, VPC Endpoints (Gateway vs Interface), PrivateLink | Least privilege, cross-account trust, KMS throttling quotas, avoiding public internet egress |
| **Observability** | CloudWatch Metrics/Logs/Alarms, X-Ray / ADOT (OpenTelemetry), Managed Prometheus/Grafana | High-cardinality metric cost traps, log ingestion/retention FinOps, distributed trace propagation |

## 2. Mandatory Day-2 Operational & FinOps Checklist

Every deep-dive HLD/LLD must explicitly address:
1. **Capacity & Back-of-the-Envelope Math**: Peak/average RPS, payload size, bandwidth, 1–3 year storage growth, burst factor (3x–10x).
2. **AWS Quota & Scaling Cliffs**: Identify which AWS soft/hard quota breaks first at 10x scale and how it is requested or sharded around.
3. **Failure Modes & Blast Radius**: AZ failure, downstream timeout, retry storm (exponential backoff + full jitter + circuit breaker), poison-pill messages (DLQ + redrive policy), partial writes (idempotency keys / transactional outbox).
4. **FinOps Cost Drivers**: Call out the top 3 AWS line items — especially sneaky ones (NAT Gateway per-GB charges, cross-AZ data transfer, CloudWatch Logs ingestion, API Gateway at high RPS, DynamoDB GSI write amplification).
5. **Security & Compliance Boundaries**: VPC subnets (public/private/isolated), VPC endpoints, IAM least-privilege roles, encryption in transit (TLS 1.2+) and at rest (KMS), PII handling.
6. **Rollout, Migration & Exit Ramp**: Dark launch / dual-write / shadow traffic / cutover / rollback plan without downtime.
7. **Official AWS Links**: Cite verified `docs.aws.amazon.com` / `aws.amazon.com` URLs via `researcher` for every major limit, SLA, or service behavior claimed.

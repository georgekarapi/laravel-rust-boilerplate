---
name: postgres-and-redis
description: Work on PostgreSQL migrations, Redis cache and sessions, and queue persistence or retries in this Laravel Rust boilerplate.
---

# Postgres and Redis

Use the `database-and-models` and `queues-and-workflows` skills for framework APIs. Read `.env.example` and `compose.yaml` for the local setup. `docker compose up -d --wait` starts the two backing services.

- PostgreSQL is the source of truth. Test migrations against PostgreSQL and use forward-compatible changes for a rolling deploy. Keep irreversible cleanup separate from the release that stops using the old data.
- Redis database 0 holds sessions and queues; database 1 holds cache. Keep numeric database paths out of `REDIS_URL` because they can override this split. Use separate Redis services for separate environments and avoid commands that flush all databases.
- Expect jobs to be retried. Make durable side effects idempotent and keep serialized payloads compatible with jobs already queued. Dispatch work that depends on a write only after its transaction commits.
- When changing service wiring, check real PostgreSQL and Redis connections as well as application tests. `/up` checks web startup; it does not prove a worker has processed a job.

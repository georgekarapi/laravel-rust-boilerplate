# Laravel Rust Boilerplate for Railway

[![GitHub stars](https://img.shields.io/github/stars/georgekarapi/laravel-rust-boilerplate?style=flat&logo=github)](https://github.com/georgekarapi/laravel-rust-boilerplate/stargazers)
[![Rust 1.99](https://img.shields.io/badge/Rust-1.99-964B32?logo=rust&logoColor=white)](rust-toolchain.toml)
[![Railway deployment guide](https://img.shields.io/badge/Railway-deployment_guide-53389E?logo=railway&logoColor=white)](docs/railway-template.md)
[![License: MIT](https://img.shields.io/badge/license-MIT-146C43)](LICENSE.md)

A full-stack starter for building **Laravel Rust** apps on **Railway**, with PostgreSQL, Redis-backed jobs and sessions, and a React + TypeScript frontend using Inertia and Vite+. It includes local development with Docker Compose, a production Dockerfile for the web app and queue worker, and nine project skills for AI coding agents.

**[Run locally](#run-locally) · [Deploy on Railway](#deploy-on-railway) · [Work with an AI agent](#work-with-an-ai-agent) · [Star history](#star-history)**

## Run locally

You’ll need Docker Compose, [rustup](https://rustup.rs/) (the repo pins Rust 1.99), and Node.js 24.11 or newer on the 24.x line. From a fresh checkout:

```sh
git clone https://github.com/georgekarapi/laravel-rust-boilerplate.git
cd laravel-rust-boilerplate
cp .env.example .env
docker compose up -d --wait
cargo run --locked -- key:generate
cargo run --locked -- migrate
npm ci
npm run dev
```

Open **[localhost:8000](http://localhost:8000)**. The dev command starts the Rust server, queue worker, and Vite dev server together. Postgres and Redis listen on localhost ports `55432` and `56379`. To change them, set `POSTGRES_PORT` or `REDIS_PORT` in `.env` and update the matching connection URL.

**Try the worker.** With `npm run dev` still running, open a second terminal and dispatch a job:

```sh
cargo run --locked -- queue:smoke first-job
```

Look for `Queue smoke job processed` and the marker `first-job` in the worker logs. That checks the path from the app through Redis to a separate process, beyond what a successful `/up` response tells you.

## Deploy on Railway

Follow the **[Railway setup guide](docs/railway-template.md)** to provision Web, Worker, PostgreSQL, and Redis. It includes the start and migration commands, private service references, and a per-installation `APP_KEY` shared by Web and Worker. The guide also covers generating and testing your own one-click template. The deployment link above opens the guide, not a Marketplace installer.

## Work with an AI agent

Open the repo in Codex, OpenCode, or Claude Code and ask for a change. [`AGENTS.md`](AGENTS.md) maps tasks to skills and lists the commands to verify a change. The [nine project skills](.agents/skills/) need no global install; `.claude/skills` links to the same directory for Claude Code discovery.

The skills cover Rust handlers, Inertia pages, validation, authorization, models and migrations, tests, and background jobs. For framework questions, the agent can look up the docs **for the Laravel Rust version in your lockfile**. For operational questions, it has runbooks for this repo’s [Postgres and Redis setup](.agents/skills/postgres-and-redis/SKILL.md) and [Railway deployment](.agents/skills/railway-deployment/SKILL.md).

**Example prompts:**

- “Add a bookmarks page with an Inertia form. Store bookmarks in Postgres and write a test that prevents one user from editing another user’s bookmarks.”
- “Move report generation into a Redis job. Make retries safe so a retry won’t create a second report.”
- “The Railway web service is healthy, but jobs aren’t running. Walk me through `queue:smoke` and the worker settings without printing any secrets.”

## Verify a change

```sh
cargo test --locked
npm run check
npm run build
docker build -t laravel-rust-boilerplate .
```

This community boilerplate is based on the [official Laravel Rust application skeleton](https://github.com/laravel/rust/tree/af5a71e6cc376e17101377af2498388d3012c1b6). Laravel Rust is in beta; keep both lockfiles when testing upgrades. See the [MIT license](LICENSE.md) or [open an issue](https://github.com/georgekarapi/laravel-rust-boilerplate/issues) for starter-specific questions.

## Star history

<a href="https://www.star-history.com/?repos=georgekarapi%2Flaravel-rust-boilerplate">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/chart?repos=georgekarapi/laravel-rust-boilerplate&amp;type=date&amp;theme=dark">
    <img alt="GitHub stars over time for Laravel Rust Boilerplate" src="https://api.star-history.com/chart?repos=georgekarapi/laravel-rust-boilerplate&amp;type=date">
  </picture>
</a>

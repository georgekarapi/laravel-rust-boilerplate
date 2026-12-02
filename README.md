# Laravel Rust on Railway

A Laravel Rust starter with PostgreSQL, Redis, and Inertia 3 + React + TypeScript. Vite+ builds the browser assets; the Rust web service serves them alongside the app. A separate worker processes Redis jobs using the same build.

## Deploy on Railway

The [Railway template setup](docs/railway-template.md) defines the four services, private connections, per-deployment app key, pre-deploy migrations, and health check. It includes the steps to create the template and obtain its deploy button.

## Run locally

Install Docker Compose, Rust via `rustup`, and Node.js 24.11 or newer on the 24.x line.

```sh
docker compose up -d --wait
cp .env.example .env
cargo run --locked -- key:generate
cargo run --locked -- migrate
npm ci
npm run dev
```

Open [localhost:8000](http://localhost:8000). The dev command starts the web server, queue worker, and Vite+ with hot reload. The Compose databases bind to localhost on ports `55432` and `56379` and persist across container restarts. To change either port, set `POSTGRES_PORT` or `REDIS_PORT` in `.env` and update its connection URL to match.

```sh
cargo test --locked
npm run check
npm run build
docker build -t laravel-rust-boilerplate .
```

## AI coding skills

Start with [`AGENTS.md`](AGENTS.md). `.agents/skills/` includes the upstream Laravel Rust skills and two additional runbooks for Railway deployment and Postgres/Redis operations. These guide coding agents working in the repo and require no runtime AI keys.

Based on the [official Laravel Rust starter](https://github.com/laravel/rust/tree/af5a71e6cc376e17101377af2498388d3012c1b6), released under the [MIT license](LICENSE.md). Laravel Rust is in beta; keep `Cargo.lock` and `package-lock.json` committed and test upgrades together.

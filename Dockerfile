FROM node:24.15.0-bookworm-slim AS frontend
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci
COPY vite.config.ts tsconfig.json ./
COPY resources ./resources
COPY public ./public
RUN npm run build

FROM rust:1.99-bookworm AS backend
WORKDIR /app
COPY Cargo.toml Cargo.lock build.rs ./
COPY database ./database
COPY src ./src
# Rebuild the app when Docker changes the source snapshot; keep cached dependencies.
RUN --mount=type=cache,target=/usr/local/cargo/registry \
    --mount=type=cache,target=/app/target \
    cargo clean --release -p laravel-rust-skeleton \
    && cargo build --locked --release \
    && cp target/release/laravel-rust-skeleton /laravel-app

FROM debian:bookworm-slim
RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates \
    && rm -rf /var/lib/apt/lists/* \
    && mkdir -p /app/storage/app /app/storage/logs \
    && chown -R 10001:10001 /app/storage
WORKDIR /app
COPY --from=backend /laravel-app ./laravel-app
COPY --from=frontend /app/public ./public
COPY resources/views ./resources/views
ENV APP_ENV=production APP_DEBUG=false SERVER_HOST=0.0.0.0
USER 10001:10001
CMD ["sh", "-c", "exec ./laravel-app serve --port \"${PORT:-${SERVER_PORT:-8000}}\""]

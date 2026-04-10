# Agent notes (Rust web service)

## Layout

- Rust workspace with Axum/Actix-style servers in mind (bring your own crates).
- **postgres** and **redis** services with healthchecks; URLs exposed as `DATABASE_URL` and `REDIS_URL` in the workspace service environment.

## Commands

- `cargo build`, `cargo test`, `cargo clippy`, `cargo fmt`

## Safety

Do not commit production connection strings or TLS private keys.

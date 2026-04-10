# Agent notes (Rust CLI)

## Layout

- Rust toolchain via dev container image; `CARGO_HOME` / `RUSTUP_HOME` under `/workspace` with named volumes for registry/git caches and `target/`.

## Commands

- `cargo build`, `cargo test`, `cargo clippy`, `cargo fmt`

## Safety

Do not commit tokens in `Cargo.toml` `[patch]` URLs or custom registries with credentials.

# Local development (Rust CLI)

Rust builds run inside the workspace container. Cargo registry caches and the `target/` directory use Docker volumes to reduce host churn.

## Prerequisites

- Docker with Compose v2

## Start

```bash
chmod +x bin/dc .devcontainer/scripts/*.sh
./bin/dc up -d
./bin/dc exec workspace bash
```

Initialize a binary crate when needed:

```bash
cargo init --name your_cli
```

## Tooling

- `rustfmt.toml` and `clippy.toml` are starting points; adjust for your project policies.

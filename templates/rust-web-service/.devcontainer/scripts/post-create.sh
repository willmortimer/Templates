#!/usr/bin/env bash
set -euo pipefail

rustup component add rustfmt clippy

if [[ -f Cargo.toml ]]; then
  cargo fetch
else
  echo "No Cargo.toml yet; run: cargo init --name your_service"
fi

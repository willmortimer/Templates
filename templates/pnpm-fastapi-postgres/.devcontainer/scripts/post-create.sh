#!/usr/bin/env bash
set -euo pipefail

corepack prepare pnpm@latest --activate

if [[ -f package.json ]]; then
  pnpm install
else
  echo "No package.json yet; add one then run: pnpm install"
fi

if [[ -f pyproject.toml ]]; then
  uv sync
else
  echo "No pyproject.toml yet; copy pyproject.toml.example or create pyproject.toml then run: uv sync"
fi

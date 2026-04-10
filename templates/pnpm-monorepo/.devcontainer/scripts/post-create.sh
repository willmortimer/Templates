#!/usr/bin/env bash
set -euo pipefail

corepack prepare pnpm@latest --activate

if [[ -f package.json ]]; then
  pnpm install
else
  echo "No package.json yet; add workspace root package.json then run: pnpm install"
fi

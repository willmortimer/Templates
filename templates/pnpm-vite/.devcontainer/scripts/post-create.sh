#!/usr/bin/env bash
set -euo pipefail

corepack prepare pnpm@latest --activate

if [[ -f package.json ]]; then
  pnpm install
else
  echo "No package.json yet; add one then run: pnpm install"
fi

#!/usr/bin/env bash
set -euo pipefail

corepack prepare pnpm@latest --activate

if [[ -f package.json ]]; then
  pnpm install
else
  echo "No package.json yet; scaffold with: pnpm create next-app@latest ."
fi

#!/usr/bin/env bash
set -euo pipefail

if [[ -f pyproject.toml ]]; then
  uv sync --all-groups
else
  echo "No pyproject.toml yet; copy pyproject.toml.example to pyproject.toml then run: uv sync --all-groups"
fi

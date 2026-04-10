#!/usr/bin/env bash
# Validates required files exist for each stack under templates/.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
TEMPLATES="${ROOT}/templates"
FAILED=0

required=(
  ".devcontainer/devcontainer.json"
  ".devcontainer/Dockerfile"
  ".devcontainer/compose.yaml"
  ".devcontainer/scripts/post-create.sh"
  ".devcontainer/scripts/post-start.sh"
  ".tooling/devcontainer-launcher/Dockerfile"
  "bin/dc"
  "AGENTS.md"
  "README.local-dev.md"
  ".editorconfig"
  ".gitignore"
)

if [[ ! -d "${TEMPLATES}" ]]; then
  echo "error: missing templates directory: ${TEMPLATES}" >&2
  exit 1
fi

shopt -s nullglob
for dir in "${TEMPLATES}"/*/; do
  [[ -d "${dir}" ]] || continue
  name="$(basename "${dir}")"
  echo "checking template: ${name}"
  for rel in "${required[@]}"; do
    f="${dir}${rel}"
    if [[ ! -f "${f}" ]]; then
      echo "  missing: ${rel}" >&2
      FAILED=1
    fi
  done

  # Stack-specific expectations (warn only)
  case "${name}" in
    pnpm-vite|pnpm-next-postgres|pnpm-fastapi-postgres|pnpm-monorepo)
      if [[ ! -f "${dir}.npmrc" ]]; then
        echo "  warning: expected .npmrc for ${name}" >&2
      fi
      ;;
  esac
  case "${name}" in
    pnpm-vite|pnpm-next-postgres|pnpm-fastapi-postgres|python-uv-fastapi|rust-web-service|fullstack-minimal)
      if [[ ! -f "${dir}.env.example" ]]; then
        echo "  warning: expected .env.example for ${name}" >&2
      fi
      ;;
  esac
  case "${name}" in
    pnpm-fastapi-postgres|python-uv-fastapi|python-uv-cli)
      if [[ ! -f "${dir}pyproject.toml.example" ]]; then
        echo "  warning: expected pyproject.toml.example for ${name}" >&2
      fi
      ;;
  esac
done

if [[ "${FAILED}" -ne 0 ]]; then
  echo "check-template.sh: failed" >&2
  exit 1
fi

echo "check-template.sh: ok"

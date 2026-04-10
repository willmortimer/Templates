# Local development (pnpm monorepo)

Workspace-oriented template: **pnpm** + **Turborepo** placeholders with named volumes for the pnpm store and Turbo cache.

## Prerequisites

- Docker with Compose v2

## Start

```bash
chmod +x bin/dc .devcontainer/scripts/*.sh
./bin/dc up -d
./bin/dc exec workspace bash
pnpm install
```

## Layout

- Add applications under `apps/` (for example `apps/web`, `apps/api`).
- Add shared packages under `packages/`.
- Adjust `turbo.json` pipelines to match your task names.

## packageManager field

`package.json` pins `packageManager` for Corepack. Update the version when you adopt a newer pnpm release.

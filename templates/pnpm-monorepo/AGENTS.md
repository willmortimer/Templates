# Agent notes (pnpm monorepo)

## Layout

- **pnpm** workspace (`pnpm-workspace.yaml`) with `apps/*` and `packages/*`
- **Turborepo** (`turbo.json`) for task orchestration
- Root `package.json` is private; add real apps under `apps/` and shared libraries under `packages/`

## Commands

- `pnpm install` at the repository root
- `pnpm exec turbo run build` (or `pnpm build` using the script alias)

## Safety

Keep workspace packages `private: true` until you intentionally publish; never commit registry auth.

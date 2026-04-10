# Devcontainer templates

Copyable project scaffolds for **local development** in containers: bind-mounted source, dependency caches in volumes, and optional databases or caches via Docker Compose.

## What this answers

- **How do I bootstrap a repo with a sane devcontainer layout?** — Copy a folder from [`templates/`](templates/) and follow [`docs/customization-guide.md`](docs/customization-guide.md).
- **How do I structure local dev for this stack?** — See [`docs/template-matrix.md`](docs/template-matrix.md) and the template’s **`README.local-dev.md`**.
- **What files do I copy into a new repo?** — Everything under one `templates/<name>/` directory (self-contained).

## Principles

- **Public and generic** — No private orgs, registries, domains, or personal paths.
- **Stack-focused** — One folder per common project shape.
- **Safe by default** — No real secrets; use **`.env.example`** only with placeholders. See [Important safety note](#important-safety-note).

Longer background: [`docs/philosophy.md`](docs/philosophy.md).

## Repository layout

```text
docs/           # Philosophy, matrix, customization
shared/         # Maintainer snippets and check-template.sh
templates/      # Copy one of these into your project
```

## How to use a template

1. Copy a **`templates/<stack>/`** folder into your new repository (root or merge into existing tree).
2. Rename anything that should be project-specific (optional).
3. Read that template’s **`README.local-dev.md`**.
4. Build or enter the environment with **`bin/dc`** or your editor’s Dev Containers support.
5. Adjust **`.devcontainer/scripts/post-create.sh`** (and Compose) for your real dependencies.

### Clone only part of this repo (sparse checkout)

To pull a single template without the rest of the tree:

```bash
git clone --filter=blob:none --sparse https://github.com/<your-org-or-user>/Templates.git
cd Templates
git sparse-checkout init --cone
git sparse-checkout set templates/base shared/scripts
```

Replace `templates/base` with `templates/pnpm-vite`, `templates/python-uv-fastapi`, etc. Add `docs` if you want local copies of the guides:

```bash
git sparse-checkout set templates/pnpm-vite docs shared/scripts
```

Cone mode keeps sparse rules simple; adjust paths if your Git host or default branch differs.

## Host expectations

You need a working **Docker-compatible** CLI (`docker compose` v2). Templates aim to avoid requiring language toolchains on the host when the container provides them.

## Important safety note

- Do **not** store real secrets in these templates or in your copied project’s git history.
- Use **`.env.example`** for documentation only; keep **`.env`** local and gitignored.
- Do **not** commit private registry configuration or tokens (including in **`.npmrc`**).

## Public repo policy

This repository contains only **generic, copyable scaffolds**. Personal agent configs, private workflows, and internal conventions should live in a **separate private repository**.

## License

See [LICENSE](LICENSE).

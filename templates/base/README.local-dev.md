# Local development (base)

Minimal Dev Container: Ubuntu-based workspace with common CLI tools. Add your own language stacks in the Dockerfile or `post-create.sh`.

## Prerequisites

- Docker with Compose v2 (`docker compose`)

## Start

From the repository root:

```bash
chmod +x bin/dc .devcontainer/scripts/*.sh
./bin/dc up -d
./bin/dc exec workspace bash
```

Or use **Dev Containers: Reopen in Container** in a compatible editor.

## Customize

1. Edit `.devcontainer/Dockerfile` to install compilers, runtimes, or package managers.
2. Edit `.devcontainer/scripts/post-create.sh` for reproducible bootstrap (clone, install, codegen).
3. Add services to `.devcontainer/compose.yaml` when you need databases or caches.

See your upstream templates documentation for philosophy and a customization checklist if this file was copied from a templates repository.

# Local development

This repository uses a **Dev Container** workflow: the primary toolchain runs inside Docker, with source code bind-mounted from the host.

## Quick start

From the repository root (after copying this template):

```bash
chmod +x bin/dc .devcontainer/scripts/*.sh
./bin/dc up -d
./bin/dc exec sh
```

Or open the folder in an editor that supports Dev Containers and use **Reopen in Container**.

## Helper: `bin/dc`

`bin/dc` runs Docker Compose against `.devcontainer/compose.yaml`. Common commands:

- `./bin/dc up -d` — start services
- `./bin/dc down` — stop services
- `./bin/dc exec sh` — shell in the workspace container
- `./bin/dc logs -f` — follow logs

## Customization

Adjust `.devcontainer/scripts/post-create.sh` for your project’s install steps. See the repository’s customization guide if this file was copied from a templates monorepo.

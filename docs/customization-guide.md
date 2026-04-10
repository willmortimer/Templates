# Customization guide

After copying a template folder into your own repository, walk through this checklist so the environment matches your project.

## 1. Copy and rename

- Copy `templates/<stack>/` (or a sparse-checkout of that path) to your repo root, or merge files into an existing layout.
- Rename any placeholder service names, image names, or project labels if they clash with your conventions.

## 2. Read the stack README

- Open **`README.local-dev.md`** in the template you chose. It describes ports, environment variables, and day-to-day commands.

## 3. Environment variables

- Copy **`.env.example`** to **`.env`** (never commit `.env`).
- Replace placeholder values with values appropriate for **local** development only.

## 4. Bootstrap scripts

- Edit **`.devcontainer/scripts/post-create.sh`** to install dependencies your app actually needs (package installs, `pnpm install`, `uv sync`, etc.).
- Use **`.devcontainer/scripts/post-start.sh`** for lightweight steps that should run when the container starts (optional).

## 5. Compose and ports

- Adjust **`.devcontainer/compose.yaml`** if you need different published ports or extra services.
- Keep published ports documented in `README.local-dev.md`.

## 6. Application manifests

- Add a real **`package.json`**, **`Cargo.toml`**, **`pyproject.toml`**, or equivalent as your app grows. Example files (`*.example`) in some templates are hints only—rename or replace them.

## 7. Dev Container features (optional)

- You can extend **`.devcontainer/devcontainer.json`** with [dev container features](https://containers.dev/features) for Git, CLI tools, or language runtimes—prefer small, well-maintained features.

## 8. `bin/dc` helper

- **`bin/dc`** wraps `docker compose` against `.devcontainer/compose.yaml`. You can extend it with project-specific subcommands or switch to your editor’s built-in Dev Containers UI only.

## 9. Security reminders

- Do not commit tokens, private registry auth, or machine-specific paths.
- Do not add `.npmrc` entries that embed credentials.

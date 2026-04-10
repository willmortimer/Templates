# Philosophy

These templates exist so you can bootstrap a repository with a **sane, repeatable local development environment** without installing language toolchains on the host or letting dependency caches and build artifacts clutter your machine.

## Core ideas

1. **Bind-mount source code**  
   Project files live on the host and are mounted into the container. Edits are immediate in both places.

2. **Isolate high-churn data**  
   Dependency stores (`node_modules`, `.pnpm-store`, Python virtualenvs, Rust `target/`, etc.) and heavy caches live in **named volumes** or container-local paths—not on the host filesystem unless you choose otherwise.

3. **One primary workspace container**  
   Your editor attaches to a single stable `workspace` service. That keeps “where do I run commands?” obvious.

4. **Compose for sidecars**  
   Databases, caches, and other supporting services run as additional Compose services when the stack needs them—not baked into the workspace image unless necessary.

5. **Bootstrap in the repo**  
   First-time setup belongs in committed scripts (for example `post-create.sh`), not in personal shell dotfiles. That makes onboarding another machine or teammate predictable.

6. **Minimal host opinions**  
   Templates assume a working **Docker-compatible** CLI on the host. They do **not** assume Node, Rust, or Python on the host for day-to-day work when the container provides those toolchains.

## What this is not

- **Not** production deployment definitions.
- **Not** a secret manager—use `.env` locally (gitignored) and `.env.example` with placeholders only.
- **Not** a place for private org URLs, registries, or personal machine paths.

## Public template policy

This repository holds **generic, copyable scaffolds** only. Personal agent configuration, private workflows, and internal conventions belong in a separate private repository.

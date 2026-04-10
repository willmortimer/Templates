# Local development (Unix CLI sandbox)

Disposable environment for shell scripts, portable CLI tooling, and Bats tests.

## Prerequisites

- Docker with Compose v2

## Start

```bash
chmod +x bin/dc .devcontainer/scripts/*.sh
./bin/dc up -d
./bin/dc exec workspace bash
```

## Tooling

- **ShellCheck**: `.shellcheckrc` is a starting point.
- **Make**: see `Makefile.example` for suggested `check` / `test` targets.
- **Bats**: `bats/example.bats` demonstrates a minimal test.

Create a `scripts/` directory for your shell entrypoints and point ShellCheck or Make at those paths.

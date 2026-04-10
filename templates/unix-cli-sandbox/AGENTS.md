# Agent notes (Unix CLI sandbox)

## Layout

- Debian-based workspace with **bats**, **shellcheck**, **make**, and common CLI utilities.
- Example tests live under `bats/`; scripts often live under `scripts/` (create as needed).

## Commands

- `shellcheck` on shell scripts before committing changes.
- `bats bats/` once you add real tests.

## Safety

Avoid embedding host-specific paths or credentials in shell scripts checked into the repository.

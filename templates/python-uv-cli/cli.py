"""Example Typer entrypoint — rename module or split into a package as the CLI grows."""

from __future__ import annotations

import typer

app = typer.Typer(help="Example CLI scaffold.")


@app.command()
def hello(name: str = "world") -> None:
    typer.echo(f"Hello, {name}.")


def main() -> None:
    app()


if __name__ == "__main__":
    main()

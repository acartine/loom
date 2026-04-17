# loom-cli

The `loom` binary. Clap-based CLI around `loom-core` plus self-update/uninstall/doctor helpers.

## Key Files

- **`src/main.rs`** — `Cli` / `Commands` clap definitions; dispatch to `commands/*`
- **`src/templates.rs`** — bundled template registry (`minimal`, `knots_sdlc`); files are embedded via `include_str!` from `templates/`
- **`src/commands/`** — one module per subcommand

## Key Subcommands

`init`, `template list`, `validate`, `build`, `graph`, `sim`, `diff`, `check-compat`, `update`, `uninstall`, `doctor`, `completions`. See `src/main.rs` for exact flags.

## Tests

Integration tests in `tests/` run the binary against fixtures in `tests/fixtures/knots_sdlc` and verify install/uninstall/update flows on a temporary prefix.

# codegen

Emit validated `WorkflowIR` to target artifacts.

## Key Files

- **`mod.rs`** — `generate(ir, target)` dispatcher; `CodegenTarget` enum (`Rust`, `Go`, `Python`)
- **`rust.rs`** — Rust enum/trait generator
- **`go.rs`** — Go type generator
- **`python.rs`** — Python class generator
- **`toml_emit.rs`** — IR → TOML round-trip representation (`loom build --emit toml`)
- **`knots_bundle.rs`** — Knots bundle archive emitter (`loom build --emit knots-bundle`)

## Key Functions

- `generate(ir, CodegenTarget::{Rust,Go,Python})` — produce language source
- `toml_emit::emit(ir)` — produce TOML
- `knots_bundle::emit(ir)` — produce Knots bundle

The CLI `build` subcommand picks between these via `--lang` or `--emit`.

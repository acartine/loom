# commands

One module per `loom` subcommand. Each exposes a `run(...)` that returns `miette::Result<()>`.

## Key Files

- **`mod.rs`** — re-exports every submodule
- **`validate.rs`** — `loom validate` — `validate_workflow()` and pretty-print diagnostics
- **`build.rs`** — `loom build` — select `EmitFormat` (Rust/Go/Python/Toml/KnotsBundle) and write to stdout
- **`graph.rs`** — `loom graph` — dispatch to `graph::render` with `RenderFormat`
- **`sim.rs`** — `loom sim` — interactive walker over `SimState`
- **`diff.rs`** — `loom diff` — structural diff of two workflow dirs
- **`compat.rs`** — `loom check-compat` — Safe/Breaking/Migration classification with optional state-map emission
- **`init.rs`** — `loom init` — scaffold a workflow from a template
- **`template.rs`** — `loom template list` — enumerate bundled templates
- **`update.rs`** — `loom update` — self-update via GitHub release asset redirects
- **`uninstall.rs`** — `loom uninstall` — remove the installed binary and optionally channel dirs
- **`doctor.rs`** — `loom doctor` — health check and optional completions fix
- **`completions.rs`** — `loom completions` — emit shell completion script
- **`install_paths.rs`** — path helpers (`BIN_NAME`, `CHANNEL_DIR_NAME`, install-location validation) shared by update/uninstall/doctor

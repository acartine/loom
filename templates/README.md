# templates

Bundled workflow templates. Files are embedded into the `loom` binary via `include_str!` from `crates/loom-cli/src/templates.rs` and materialized on disk by `loom init [--template <id>] <name>`.

## Key Files

- **`knots_sdlc/`** — full SDLC template: `loom.toml`, `workflow.loom`, 6 prompts, 6 profiles (autopilot variants, semiauto variants)

The `minimal` template has no directory here — its contents are inlined as string literals in `loom-cli/src/templates.rs`.

Edit the files under `knots_sdlc/` to update the bundled template; rebuild the CLI to pick up changes.

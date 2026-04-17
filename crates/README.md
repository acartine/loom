# crates

Cargo workspace members.

## Key Files

- **`loom-core/`** — library: parse, lower, validate, render, codegen
- **`loom-cli/`** — binary: `loom` CLI (clap-based), wraps `loom-core`

Workspace dependencies (pest, clap, petgraph, serde, miette, thiserror) are declared in the top-level `Cargo.toml`.

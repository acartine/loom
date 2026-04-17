# loom-core

Core library: parse `.loom` DSL, lower to IR, validate the state graph, render/emit output.

Public entry points live in `src/lib.rs`:

- `load_workflow(dir)` — read `loom.toml`, parse `workflow.loom`, lower to IR, load prompts
- `validate_workflow(dir)` — `load_workflow` + graph validation + per-profile subgraph validation + orphaned-prompt detection

## Key Files

- **`src/lib.rs`** — library facade
- **`src/grammar.pest`** — pest grammar for the `.loom` DSL
- **`src/config.rs`** — `LoomConfig`/`WorkflowConfig` parsed from `loom.toml`
- **`src/error.rs`** — `LoomError`, `LoomWarning`, `Diagnostics` accumulator
- **`src/diff.rs`** — structural diff between two IRs
- **`src/compat.rs`** — classifies diffs as Safe/Breaking/Migration (spec §8.1)
- **`src/sim.rs`** — interactive walk over the workflow graph

## Key Submodules

- **`parse/`** — pest-based parser, AST types
- **`ir/`** — `WorkflowIR` and `lower::lower_with_config`
- **`prompt/`** — markdown + YAML frontmatter prompt parser
- **`graph/`** — petgraph builder, validator, profile subgraph extractor, renderer
- **`codegen/`** — Rust/Go/Python source emitters plus TOML and Knots bundle emitters

# loom-core/src

Library source for the workflow compiler.

## Key Files

- **`lib.rs`** — exposes `load_workflow`, `validate_workflow`; declares all submodules
- **`grammar.pest`** — pest grammar for `workflow.loom` and standalone profile files
- **`config.rs`** — `load_config()` / `parse_config()` for `loom.toml`
- **`error.rs`** — `LoomError`, `LoomWarning`, `Diagnostics`, `LoomResult`
- **`diff.rs`** — `diff_workflows()`, `format_diff()`; `Change`/`ChangeKind`
- **`compat.rs`** — `check_compat()` severity classification; `CompatChange`, `Severity`
- **`sim.rs`** — `SimState`, `SimTransition`, interactive walker

## Key Submodules

- **`parse/`** — AST + pest glue
- **`ir/`** — `WorkflowIR`, lowering pass
- **`prompt/`** — markdown prompt frontmatter parser
- **`graph/`** — graph build, validate, render, profile subgraph
- **`codegen/`** — per-target emitters

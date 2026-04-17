# Loom Architecture

Loom is a validating compiler for agent/human workflows: it parses `.loom` DSL source, lowers it to an IR, validates the state graph, and emits typed code (Rust/Go/Python), TOML, Knots bundles, or graph renderings (Mermaid/DOT/ASCII).

For the canonical vocabulary used throughout the code and docs, see [TAXONOMY.md](TAXONOMY.md).

## Data/Control Flow

```
workflow dir (loom.toml + workflow.loom + prompts/*.md + profiles/*.loom)
        │
        ▼
  config::load_config   ──►  parse::parse_workflow (pest grammar → AST)
        │                              │
        └──────────────┬───────────────┘
                       ▼
        ir::lower::lower_with_config ──► WorkflowIR (states, steps, phases, profiles, prompts)
                       │
                       ▼
        graph::build_graph + graph::validate    (DAG checks, reachability, orphans)
                       │
            ┌──────────┼──────────┬──────────────┐
            ▼          ▼          ▼              ▼
       codegen::*   graph::render   sim       diff / compat
    (rust/go/py/   (mermaid/dot/  (walk)    (structural diff,
     toml/knots)    ascii)                   backward-compat)
```

`load_workflow` is the library entry point; `validate_workflow` runs it plus all graph checks.

## Directory Map

| Path | Purpose |
|------|---------|
| [`crates/`](crates/README.md) | Cargo workspace with the core library and CLI |
| [`crates/loom-core/`](crates/loom-core/README.md) | Parser, IR, graph, validation, codegen, prompt loading |
| [`crates/loom-cli/`](crates/loom-cli/README.md) | `loom` binary — subcommands and integration tests |
| [`tests/`](tests/README.md) | Shared workspace fixtures (`knots_sdlc`, `knots_sdlc_v2`) |
| [`templates/`](templates/README.md) | Bundled workflow templates embedded into the CLI via `include_str!` |
| [`scripts/`](scripts/README.md) | Release channel install/use scripts and installer smoke test |
| `docs/` | User-facing documentation (getting started, releasing, schema) |
| `.github/workflows/` | CI (`ci.yml`) and tagged release automation (`release.yml`) |
| `schema.md` | Language specification for the `.loom` DSL |
| `install.sh` | curl-based release installer for Linux/macOS |

## Key Entry Points

- **Library**: `crates/loom-core/src/lib.rs` — `load_workflow()`, `validate_workflow()`
- **Binary**: `crates/loom-cli/src/main.rs` — clap subcommands dispatch to `commands/*`
- **Grammar**: `crates/loom-core/src/grammar.pest` — pest grammar for the `.loom` DSL
- **Installer**: `install.sh` — published at `raw.githubusercontent.com/acartine/loom/main/install.sh`

## Build System

Cargo workspace (`Cargo.toml` at root) with two members: `loom-core` (library) and `loom-cli` (binary).

```bash
cargo build --workspace
cargo test --workspace
cargo install --locked --path crates/loom-cli    # local install
cargo run -p loom-cli -- validate tests/fixtures/knots_sdlc
```

Release binaries are built by `.github/workflows/release.yml` and distributed through GitHub release assets; the installer redirects through `loom update` self-update flow.

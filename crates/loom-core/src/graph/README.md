# graph

Build the workflow state graph from IR and validate it.

## Key Files

- **`mod.rs`** — `WorkflowGraph`, `EdgeKind`, `build_graph()`
- **`validate.rs`** — full-workflow validation (dead states, terminal reachability, produce-has-success, orphaned prompts, warnings)
- **`profile.rs`** — `extract_profile_subgraph()` filters IR to a single profile for per-profile validation
- **`render.rs`** — emit Mermaid, DOT, or ASCII from the graph

## Key Types

- `WorkflowGraph` — petgraph `DiGraph<String, EdgeKind>` plus a name→`NodeIndex` index
- `EdgeKind` — `Claim { step }` | `Outcome { outcome, is_success }` | `PhaseLink { phase }` | `Wildcard`
- `RenderFormat` — `Mermaid` | `Dot` | `Ascii`

## Key Functions

- `build_graph(ir)` — construct the petgraph from states, steps, prompt outcomes, wildcard transitions
- `validate(ir)` — run all validation passes, returning a `Diagnostics`
- `render(ir, format)` — render the graph to the chosen textual format

Per spec §3.2, explicit prompt outcome routing takes precedence over implicit phase transitions.

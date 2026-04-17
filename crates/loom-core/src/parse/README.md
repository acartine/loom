# parse

Parse `.loom` DSL source using pest and build the AST.

## Key Files

- **`mod.rs`** — `parse_workflow()`, `parse_profile_file()`; pest `Rule` builders
- **`ast.rs`** — AST node types (`Workflow`, `Declaration`, `ActionDecl`, `PhaseDecl`, `ProfileDecl`, `StepDecl`, `QueueDecl`, `TerminalDecl`, `EscapeDecl`, `ActionType`, `Executor`, `Constraint`, `ActionOutput`, `GateKind`, `IncludeDecl`, `WildcardTransitionDecl`)

## Key Functions

- `parse_workflow(input)` — parse a `workflow.loom` entry file
- `parse_profile_file(input)` — parse a standalone profile file included from `workflow.loom`

The pest grammar itself lives one level up at `src/grammar.pest`.

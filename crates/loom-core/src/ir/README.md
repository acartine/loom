# ir

Intermediate representation for a fully-resolved workflow.

## Key Files

- **`mod.rs`** — IR type definitions
- **`lower.rs`** — AST → IR lowering, include resolution, step/queue synthesis, prompt loading, duplicate detection

## Key Types

- `WorkflowIR` — top-level container: states, steps, phases, profiles, prompts, wildcard targets
- `StateDef` — `Queue` / `Action` / `Terminal` / `Escape` variants with helpers (`is_produce`, `is_gate`, `executor`, …)
- `StepDef` — named queue → action claim edge
- `PhaseDef` — one produce step + optional gate step
- `ProfileDef` — selection of phases with per-action `ActionOverride`s

## Key Functions

- `lower::lower(ast, dir)` — lower without config metadata
- `lower::lower_with_config(ast, dir, default_profile)` — lower and attach config-supplied default profile; returns `(WorkflowIR, Diagnostics)`

Shorthand `step X -> Y` lacking a queue is synthesized as `ready_for_<action>` during lowering.

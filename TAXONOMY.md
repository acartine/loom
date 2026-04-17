# Loom Taxonomy

> Shared vocabulary for this codebase. Humans: edit freely — your definitions win.
> Agents: read before writing code. Update via `/taxonomize` (preserves human edits).

Last auto-run: 2026-04-17 · Scope: `/` (full repo)

## How to read this file

- **Nouns** are domain entities and concepts.
- **Verbs** are operations performed on nouns.
- **Phrases** are compound terms that carry more meaning than their parts.
- Citations like `path/file.ext:42` anchor each term to real usage.
- `<!-- human -->` marks hand-written entries; `<!-- auto -->` marks generated ones.
- ⚠ markers flag things to review: `overloaded`, `ambiguous`, `stale`, `divergence`.

---

## Nouns

### Action <!-- auto -->
A state where work happens. Either a `produce` (creates output) or a `gate` (makes a pass/fail decision). Carries an `executor`, a referenced prompt, optional output, and zero or more constraints.
- `crates/loom-core/src/ir/mod.rs:28` — `StateDef::Action`
- `crates/loom-core/src/parse/ast.rs:31` — `ActionDecl`
- `schema.md:165` — "An action state is where work happens."

### Artifact <!-- auto -->
Tangible output produced by an action (code, plan, review). Declared via `ActionOutput { artifact_type, access_hint }`.
- `crates/loom-core/src/parse/ast.rs:59` — `ActionOutput`
- `schema.md:173` — "`produce` actions create output (code, plans, artifacts)."
- Aliases: `output` (when used in the action/profile sense — ⚠ overloaded).

### Constraint <!-- auto -->
Behavioral boundary on an action session: `read_only`, `no_git_write`, or `metadata_only`.
- `crates/loom-core/src/parse/ast.rs:66` — `Constraint`
- `crates/loom-core/src/grammar.pest:62` — grammar
- `schema.md:183` — "`constraint` declares behavioral boundaries for the action session."

### Diagnostic <!-- auto -->
An accumulated error or warning emitted during parse/lower/validate. Collected in `Diagnostics { errors, warnings }`.
- `crates/loom-core/src/error.rs:114` — `Diagnostics`

### Escape state <!-- auto -->
A non-terminal waiting state reachable from any non-terminal via a wildcard transition. May re-enter the workflow (e.g. `deferred`). Unlike terminals, escapes are valid outcome targets without being claimable.
- `crates/loom-core/src/ir/mod.rs:42` — `StateDef::Escape`
- `crates/loom-core/src/grammar.pest:68` — grammar
- `schema.md:208` — "An escape state is reachable from any non-terminal state via a wildcard transition."
- `README.md:77` — "Escape states are non-terminal waiting states …"

### Executor <!-- auto -->
Who owns an action: `agent` or `human`. Declared on the action and overridable per profile.
- `crates/loom-core/src/parse/ast.rs:54` — `Executor`
- `crates/loom-core/src/grammar.pest:55` — grammar
- `schema.md:175` — "`executor` declares who owns this action."

### Gate <!-- auto -->
An action type that makes a pass/fail decision. Further classified by `GateKind`: `approve`, `auth`, or `review`.
- `crates/loom-core/src/parse/ast.rs:43` — `ActionType::Gate`
- `crates/loom-core/src/parse/ast.rs:47` — `GateKind`
- `schema.md:174` — "`gate` actions make pass/fail decisions (reviews, approvals, auth checks)."
- ⚠ overloaded: also a verb (see Verbs below).

### IR (WorkflowIR) <!-- auto -->
Intermediate representation of a fully-resolved workflow: all names resolved, all includes loaded, all prompts parsed. Produced by `ir::lower::lower_with_config`.
- `crates/loom-core/src/ir/mod.rs:10` — `WorkflowIR`
- `crates/loom-core/src/lib.rs:33` — `load_workflow`
- Aliases: `workflow IR`.

### Knot <!-- auto -->
The unit of work that flows through the workflow. Loom compiles workflows that Knots consumes and executes; the prompt's outcome routing decides where a knot goes next.
- `schema.md:7` — "workflow engines (such as Knots) consume"
- `schema.md:15` — "The prompt defines where a knot goes next."
- `schema.md:345` — "Break the knot into actionable implementation steps."
- `README.md:219` — "Loom is the workflow definition and validation layer for Knots"

### Outcome <!-- auto -->
A named outbound edge from an action to a target state. Declared in prompt frontmatter under `success:` or `failure:`; the key becomes an enum variant and the value is a target state identifier.
- `crates/loom-core/src/prompt/mod.rs:12` — `PromptFile.success` / `.failure`
- `crates/loom-core/src/graph/mod.rs:18` — `EdgeKind::Outcome`
- `schema.md:297` — "Success outcomes: named outcomes that route to target states."
- `schema.md:319` — "Every outbound edge from an action state is declared in the prompt frontmatter, not in the `.loom` file."

### Override <!-- auto -->
A per-profile modification to an action's `executor` or `output`. Applied when extracting a profile subgraph.
- `crates/loom-core/src/ir/mod.rs:160` — `ActionOverride`
- `crates/loom-core/src/parse/ast.rs:113` — `OverrideDecl`
- `crates/loom-core/src/grammar.pest:102` — grammar

### Phase <!-- auto -->
A group that pairs one `produce` step with an optional `gate` step. Phases are the unit that profiles select.
- `crates/loom-core/src/ir/mod.rs:142` — `PhaseDef`
- `crates/loom-core/src/parse/ast.rs:92` — `PhaseDecl`
- `schema.md:271` — "A phase groups a produce step with its gate step."

### Profile <!-- auto -->
A selection of phases plus optional action overrides. Determines which phases are active and who owns each action in this execution mode (e.g. `autopilot`, `semiauto`).
- `crates/loom-core/src/ir/mod.rs:167` — `ProfileDef`
- `crates/loom-core/src/parse/ast.rs:99` — `ProfileDecl`
- `schema.md:398` — "Profiles select which phases are active and can override action ownership."
- `schema.md:17` — "Profiles are subgraphs, not patches."

### Prompt <!-- auto -->
A markdown file under `prompts/` with YAML frontmatter. Frontmatter declares `accept` criteria, `success`/`failure` outcome routing, and typed `params`. The body is the prompt template, rendered with `{{ param }}` substitution.
- `crates/loom-core/src/prompt/mod.rs:10` — `PromptFile`
- `schema.md:286` — "Prompt files live in `prompts/` and use markdown with YAML frontmatter."
- `schema.md:13` — "Prompts are documents, not strings."

### Queue state <!-- auto -->
A waiting state meaning "something is ready to be picked up." Usually synthesized implicitly from a step's shorthand form as `ready_for_<action>`.
- `crates/loom-core/src/ir/mod.rs:23` — `StateDef::Queue`
- `crates/loom-core/src/ir/lower.rs:17` — `synthesize_step` creates `ready_for_<action>`
- `schema.md:113` — "A queue state is a waiting point. Something is ready to be picked up."

### State <!-- auto -->
A node in the workflow graph. Exactly one of: `Queue`, `Action`, `Terminal`, `Escape`.
- `crates/loom-core/src/ir/mod.rs:22` — `StateDef`

### Step <!-- auto -->
A composite that pairs a queue state with its action state via an implicit claim transition. Written shorthand as `step plan -> planning` (synthesizes the queue) or explicitly as `step plan { ready_for_planning -> planning }`.
- `crates/loom-core/src/ir/mod.rs:135` — `StepDef`
- `crates/loom-core/src/parse/ast.rs:85` — `StepDecl`
- `schema.md:232` — "A step pairs a queue state with its action state."

### Template <!-- auto -->
A bundled workflow starter embedded into the `loom` binary via `include_str!`. Current templates: `minimal` and `knots_sdlc`. Materialized by `loom init`.
- `crates/loom-cli/src/templates.rs:11` — `TemplateDefinition`
- `crates/loom-cli/src/templates.rs:160` — registry

### Terminal state <!-- auto -->
A final resting point. No outbound transitions.
- `crates/loom-core/src/ir/mod.rs:38` — `StateDef::Terminal`
- `schema.md:193` — "A terminal state is a final resting point. No outbound transitions."

### Workflow <!-- auto -->
A directory containing `loom.toml`, `workflow.loom`, `prompts/*.md`, and optional `profiles/*.loom`. The top-level artifact the Loom compiler parses, validates, and emits.
- `crates/loom-core/src/parse/ast.rs:5` — `Workflow` (AST)
- `crates/loom-core/src/ir/mod.rs:10` — `WorkflowIR`
- `schema.md:28` — "A workflow is a directory, not a single file."

---

## Verbs

### build <!-- auto -->
Compile a validated workflow into a target artifact — Rust/Go/Python source, TOML, or Knots bundle.
- `crates/loom-cli/src/commands/build.rs` — CLI command
- `crates/loom-core/src/codegen/mod.rs:19` — `generate()`
- Subject: `WorkflowIR`. Related verbs: `generate`, `emit`, `render`.

### check-compat <!-- auto -->
Compare two workflow versions and classify each change as `safe`, `breaking`, or `migration required` (spec §8.1).
- `crates/loom-core/src/compat.rs:45` — `check_compat`
- `crates/loom-cli/src/commands/compat.rs` — CLI command

### claim <!-- auto -->
Transition from a queue state to its action state. The implicit edge produced by a step. Represented in the graph as `EdgeKind::Claim { step }`.
- `crates/loom-core/src/graph/mod.rs:14` — `EdgeKind::Claim`
- `schema.md:233` — "entering the queue leads to claiming the action."
- Subject: `Queue`. Related verbs: `produce`, `gate`.

### diff <!-- auto -->
Compute the structural changes between two `WorkflowIR`s (added/removed/changed states, steps, phases, profiles, outcomes).
- `crates/loom-core/src/diff.rs:40` — `diff_workflows`
- `crates/loom-cli/src/commands/diff.rs` — CLI command

### gate <!-- auto -->
Apply a gate action to decide pass/fail for a `produce` step's output.
- `crates/loom-core/src/parse/ast.rs:43` — `ActionType::Gate`
- Subject: produce step's output. Related verbs: `approve`, `review`, `auth`.
- ⚠ overloaded: also a noun (the action type; see Nouns).

### generate <!-- auto -->
Emit target-language source (Rust/Go/Python) from a `WorkflowIR`.
- `crates/loom-core/src/codegen/mod.rs:19` — `generate(ir, target)`
- Subject: `WorkflowIR`. Related verbs: `emit`, `build`.

### init <!-- auto -->
Scaffold a new workflow directory from a bundled template.
- `crates/loom-cli/src/commands/init.rs:5` — `run`
- `crates/loom-cli/src/templates.rs:185` — `init`
- Subject: filesystem directory. Related verbs: `scaffold`.

### lower <!-- auto -->
Transform a parsed AST into `WorkflowIR` — resolving includes, synthesizing implicit queues/steps, loading prompts, detecting duplicates.
- `crates/loom-core/src/ir/lower.rs` — `lower`, `lower_with_config`
- Subject: `parse::ast::Workflow`. Related verbs: `parse`, `validate`.

### parse <!-- auto -->
Turn `.loom` source text into an AST via the pest grammar.
- `crates/loom-core/src/parse/mod.rs:14` — `parse_workflow`
- `crates/loom-core/src/parse/mod.rs:25` — `parse_profile_file`
- Subject: `&str` of `.loom` source. Related verbs: `lower`.

### produce <!-- auto -->
Apply a produce action — create output (code, plans, artifacts).
- `crates/loom-core/src/parse/ast.rs:42` — `ActionType::Produce`
- `schema.md:173` — "`produce` actions create output (code, plans, artifacts)."
- Subject: action. Related verbs: `gate`.
- ⚠ overloaded: `produce` is also a grammar keyword used inside `phase { produce <step> }` to nominate which step is the produce step; and appears in action bodies as `produce <executor>`.

### render <!-- auto -->
Emit a textual representation of the workflow graph: Mermaid, DOT, or ASCII.
- `crates/loom-core/src/graph/render.rs:15` — `render`
- `crates/loom-cli/src/commands/graph.rs` — CLI command

### simulate (`sim`) <!-- auto -->
Interactively walk the workflow graph, showing available transitions from the current state.
- `crates/loom-core/src/sim.rs:8` — `SimTransition`
- `crates/loom-cli/src/commands/sim.rs` — CLI command

### validate <!-- auto -->
Run all graph checks on a `WorkflowIR` (and per-profile subgraphs): dead states, terminal reachability, produce-has-success, orphaned prompts, override validity.
- `crates/loom-core/src/lib.rs:48` — `validate_workflow`
- `crates/loom-core/src/graph/validate.rs:10` — `validate`

---

## Phrases

### "dead state" <!-- auto -->
An action that is declared but not referenced by any phase — the compiler rejects it with `LoomError::DeadState`.
- `crates/loom-core/src/error.rs:44` — `DeadState`
- `crates/loom-core/src/graph/validate.rs` — `check_dead_states`

### "default profile" <!-- auto -->
The profile selected automatically when the CLI is run without `--profile`, declared in `loom.toml` under `[workflow] default_profile`.
- `crates/loom-core/src/config.rs:16` — `default_profile`
- `crates/loom-core/src/error.rs:65` — `InvalidDefaultProfile`

### "orphaned prompt" <!-- auto -->
A `prompts/*.md` file whose stem matches no action. Flagged as an error by `validate_workflow`.
- `crates/loom-core/src/error.rs:24` — `OrphanedPrompt`
- `crates/loom-core/src/lib.rs:54` — orphan scan

### "profile subgraph" <!-- auto -->
The filtered `WorkflowIR` containing only states, steps, phases, and prompts reachable through a single profile's phases. Per-profile validation runs on this subgraph.
- `crates/loom-core/src/graph/profile.rs:10` — `extract_profile_subgraph`

### "outcome routing" <!-- auto -->
The declaration of outbound edges from an action, expressed entirely in the prompt's YAML frontmatter (not in `.loom`).
- `schema.md:317` — Outcome Routing
- `crates/loom-core/src/prompt/mod.rs:12` — `PromptFile.success` / `.failure`

### "wildcard transition" <!-- auto -->
A `* -> <state>` declaration. The compiler generates an edge from every non-terminal state to the target, typically used to reach escape or `abandoned` terminals.
- `crates/loom-core/src/parse/ast.rs:125` — `WildcardTransitionDecl`
- `crates/loom-core/src/grammar.pest:123` — grammar
- `crates/loom-core/src/graph/mod.rs:21` — `EdgeKind::Wildcard`

---

## Acronyms & Shorthand

| Short        | Expansion                       | Notes |
|--------------|---------------------------------|-------|
| AST          | Abstract Syntax Tree            | `crates/loom-core/src/parse/ast.rs` |
| CLI          | Command Line Interface          | `crates/loom-cli/` |
| DSL          | Domain-Specific Language        | the `.loom` DSL |
| IR           | Intermediate Representation     | `WorkflowIR` |
| PEG          | Parsing Expression Grammar      | via `pest` |
| PR           | Pull Request                    | conventional `output pr` ident; `autopilot_with_pr` profile |
| SDLC         | Software Development Life Cycle | `knots_sdlc` template |
| TOML         | Tom's Obvious Minimal Language  | `loom.toml` |
| YAML         | YAML Ain't Markup Language      | prompt frontmatter |

---

## Review Queue

Terms needing human attention. Resolve and remove.

- ⚠ **output** — overloaded across three legitimate uses: (a) the action's produced artifact (`ActionOutput` with `artifact_type` + optional `access_hint`), (b) the profile override clause `override <action> { output <ident> }`, (c) CLI stdout. Usage (a) and (b) share the same grammar production (`output <ident> <string?>`) and refer to the same concept, so they are consistent. Usage (c) is generic English. No rewrite needed; when precision matters, prefer "artifact" (the thing) and reserve "output" for the grammar keyword.
- ⚠ **produce** — overloaded: grammar keyword (action type *and* phase-body keyword nominating a step) *and* the verb "to produce." Readers sometimes confuse "a produce action" (the action type) with "the produce step" (the step inside a phase that calls a produce action).
- ⚠ **gate** — overloaded the same way as `produce`: action type noun and verb.
- ⚠ **step** — the term is used for both the declaration (`step plan -> planning`) and the implicit claim edge it generates. Consider whether the edge should have its own name (it is `EdgeKind::Claim` internally).
- ⚠ **§7 reference appendix drifts from shipped templates** — `schema.md` §7.2 (workflow) and §7.4 (prompts) describe an older version of the knots_sdlc template that differs from what `loom init knots_sdlc` actually scaffolds:
  - §7.2 action declarations omit the `output <type>` clauses the shipped actions carry (`output note "kno show"`, `output branch`, `output commit`).
  - §7.2 uses explicit named steps (`step plan -> planning` …) and phase refs to steps (`produce plan`), while the shipped template uses direct-action phase refs with implicit step synthesis.
  - §7.2 is missing the `escape blocked` state that the shipped workflow declares.
  - §7.4 reference prompts show `params: output_kind: { type: enum, values: [...] }` (`schema.md:~1101`, `~1240`), while the shipped `implementation.md` / `shipment.md` now carry `params: {}` and have different failure outcomes.
  §7.3 (profiles) was re-synced on 2026-04-17; §7.2 and §7.4 remain stale. Needs a separate pass to re-sync the full appendix with current templates.

### Resolved

- ~~`profile_output` / `output_kind`~~ — 2026-04-17: reconciled in favor of the grammar. `schema.md` §2.3/§2.6 now document `output_ref` on actions and `output_override` inside `override { … }`, matching `crates/loom-core/src/grammar.pest`. The typed `output_kind` enum (`local | remote | remote_main | pr`) was never enforced in the grammar and is not restored; conventional idents (`note`, `branch`, `commit`, `pr`) are noted in §2.3.

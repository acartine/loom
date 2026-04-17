# prompt

Parse prompt markdown files with YAML frontmatter.

## Key Files

- **`mod.rs`** — `parse_prompt()`, `load_prompt()`, frontmatter + body split, `{{ param }}` extraction

## Key Types

- `PromptFile` — parsed result: `accept` criteria, `success`/`failure` outcome maps, `params`, `body`, `body_params`
- `ParamDef` — typed parameter declaration (`type`, `values`, `required`, `default`, `description`)
- `ParamType` — `String` | `Int` | `Bool` | `Enum`

## Key Functions

- `parse_prompt(content)` — parse from a string
- `load_prompt(path)` — read file then parse

Referenced prompts are loaded during `ir::lower::lower_with_config` by action `prompt <name>` declarations.

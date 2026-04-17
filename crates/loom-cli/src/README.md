# loom-cli/src

Binary source.

## Key Files

- **`main.rs`** — `Cli` / `Commands` / `TemplateCommands` clap enums; `main()` dispatcher
- **`templates.rs`** — `TemplateDefinition` registry, `init()` scaffolder, `render_contents()` name substitution

## Key Submodules

- **`commands/`** — one file per subcommand (`validate`, `build`, `graph`, `sim`, `diff`, `compat`, `init`, `template`, `update`, `uninstall`, `doctor`, `completions`, `install_paths`)

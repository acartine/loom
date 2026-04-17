# loom-cli tests

Integration tests driving the compiled `loom` binary.

## Key Files

- **`cli_integration.rs`** — validates, builds, graphs, and diffs against `tests/fixtures/knots_sdlc`
- **`getting_started_integration.rs`** — walks the `docs/getting-started.md` quickstart end-to-end
- **`update_integration.rs`** — exercises `loom update` against a fake release layout
- **`uninstall_integration.rs`** — exercises `loom uninstall` on a temp-prefix install
- **`common/mod.rs`** — shared helpers (temp dirs, binary locator, fixture paths)

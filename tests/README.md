# tests

Workspace-shared fixtures consumed by `loom-core` unit tests and `loom-cli` integration tests.

## Key Files

- **`fixtures/knots_sdlc/`** — the canonical reference workflow (planning → implementation → shipment with multiple profiles); mirrors `templates/knots_sdlc/`
- **`fixtures/knots_sdlc_v2/`** — a modified version used for `diff` and `check-compat` tests

`loom-core`'s doctests and integration tests resolve paths relative to `CARGO_MANIFEST_DIR/../../tests/fixtures/...`.

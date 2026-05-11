# scripts

Helper scripts for release plumbing.

## Key Files

- **`release/channel-install.sh`** — install a specific release channel (stable/beta/…) side-by-side under `~/.local/bin/acartine_loom/<channel>`
- **`release/channel-use.sh`** — switch the active `loom` symlink between installed channels
- **`release/smoke-install.sh`** — end-to-end smoke test of the public `install.sh` flow on a temp prefix
- **`demo.sh`** — replayable asciinema demo for the README GIF

These are independent of `cargo` — they exercise the published release artifacts.

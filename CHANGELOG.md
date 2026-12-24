# Changelog

Versions are `MAJOR.MINOR.PATCH`: PATCH for fixes, MINOR for new features, MAJOR
when something existing works differently.

To release: set `VERSION` in `screen-off`, add an entry here, commit, then tag the
commit `vX.Y.Z` and push both. Users only get tagged versions.

## 1.0.0 - 2026-12-24

First numbered version.

- Powers monitors off with DDC/CI, without locking or disconnecting them
- Monitors stay off until the wake combo is pressed (Ctrl+Alt+O by default)
- `combo listen` sets the wake combo by pressing it
- `list`, `-m`, `-w` and `--on`
- Install with curl; `upgrade` to the latest or a chosen version; `version`

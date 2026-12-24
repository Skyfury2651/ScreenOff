# Changelog

Versions are `MAJOR.MINOR.PATCH`: PATCH for fixes, MINOR for new features, MAJOR
for big changes to how it works.

To release: set `VERSION` in `screen-off`, add an entry here, commit, then tag the
commit `vX.Y.Z` and push both. Users only get tagged versions.

## 1.1.0 - 2026-12-24

- `install 1.0.0` installs a specific version, newer or older. It replaces
  `upgrade 1.0.0`; `upgrade` now always gets the latest
- README: tested monitors and how to contribute

## 1.0.0 - 2026-12-24

First numbered version.

- Powers monitors off with DDC/CI, without locking or disconnecting them
- Monitors stay off until the wake combo is pressed (Ctrl+Alt+O by default)
- `combo listen` sets the wake combo by pressing it
- `list`, `-m`, `-w` and `--on`
- Install with curl; `upgrade` to the latest or a chosen version; `version`

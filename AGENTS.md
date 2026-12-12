# userscripts

Userscripts for various sites and games

## Commands
| Task | Command |
|---|---|
| Verify (all checks) | `bash tests/check.sh` |

`Verify` must pass before every commit and PR; CI runs the same command.

## Layout
| Path | Purpose |
|---|---|
| `AGENTS.md` | Agent instructions (this file; `CLAUDE.md` imports it) |
| `CHANGELOG.md` | Every user-facing change, Keep a Changelog format |
| `<site>/` | One folder per site: the script, and its README or license notice if it has one |
| `tests/check.sh` | Syntax, metadata block and update links of every script |

## Rules
- Conventional Commits. Each PR adds a line under `## [Unreleased]` in
  `CHANGELOG.md`.
- Bump a script's `@version` with every change to it: script managers only
  update when the version goes up.
- `@updateURL` and `@downloadURL` must point at the script's own path on
  `main` in this repo (checked).
- Every bug fix comes with a check that failed before the fix.

# AGENTS.md — agent harness for `headroom`

Routing + invariants for coding agents. Keep this section short: routing and rules,
not a manual. **Read this first, then `progress.md` for current state.** The RTK
command block at the bottom is auto-managed — leave it untouched.

## What this repo is

`headroom` (PyPI/npm `headroom-ai`) — the context-compression layer for LLM agents.
Polyglot: **Python** package (primary, built via maturin), a **Rust core** in `crates/`
exposed to Python as `headroom._core`, and a **TypeScript SDK** in `sdk/`. Changes often
cross the Python↔Rust boundary, so the Rust core must keep building and importing.

## Startup workflow (every session)

Before writing code:

1. Read this file, then `progress.md` (current feature, status, next step).
2. Read `feature_list.json` for the active scope and its done-criteria.
3. Run `./init.sh` to confirm the baseline is green before changing anything.
4. **One feature at a time** — work the single `active` feature. Do not start a second.

## Where things are

| Need | Path |
|---|---|
| Python package | `headroom/` |
| Rust core (crates, maturin build) | `crates/` |
| TypeScript SDK | `sdk/` |
| End-to-end tests | `e2e/` · Python tests `tests/` |
| Agent evals | `agent-evals/` |
| Verification (source of truth) | `Makefile` (`make ci-precheck`) |
| Contribution rules (authoritative) | `CONTRIBUTING.md` |

## Invariants (do not violate)

- **Real behavior proof is required** for any change that ships behavior. Unit tests, mocks,
  lint, typechecks and green CI do **not** count on their own — capture the exact command/steps
  run after the patch and the observed result (see `CONTRIBUTING.md`). Record it in `progress.md`.
- **No refactor-only changes** unless a maintainer asked, as part of a concrete fix.
- **Dependencies need written justification** (why this package, who maintains it, install
  surface) and human review. Never add a dep silently.
- **Conventional commits** are enforced (`commitlint` since `origin/main`; release-please).
- **The Rust core must build and import.** After touching `crates/`, run `make verify-rust-core`
  so the proxy doesn't silently fall back to Python-only mode.
- **Leave the `headroom:rtk-instructions` sentinel block below untouched** — it is auto-managed.

## Verification (run from repo root)

```bash
./init.sh                       # = make ci-precheck (the pre-push gate; green ⇒ push won't go red)
make ci-precheck-rust           # cargo fmt --check + clippy -D warnings + cargo test
make ci-precheck-python         # smart_crusher-affected pytest set
make ci-precheck-commitlint     # conventional commits since origin/main
make verify-rust-core           # build + install + import-verify headroom._core
```

Prerequisites: an active Python **venv** with **maturin**, a **Rust toolchain**, **npx** (Node 18+)
for commitlint, and `git fetch origin main` so the commitlint gate has a base.

## Definition of done (a feature is done only when)

1. Its `done` criteria in `feature_list.json` are all met.
2. `make ci-precheck` is green (or the blocker is recorded — never claim a green you didn't produce).
3. **Real behavior proof captured** and recorded in `progress.md` with the evidence.
4. Commits are conventional; no unjustified deps; Rust core still imports.

## End of session (keep the repo restartable)

Update `progress.md` (status + evidence + single next step) and `session-handoff.md` restart
markers (`Last Updated`, `Current Objective`, `Recommended Next Step`) so the next session
resumes without re-deriving context.

---

<!-- headroom:rtk-instructions -->
# RTK (Rust Token Killer) - Token-Optimized Commands

When running shell commands, **always prefix with `rtk`**. This reduces context
usage by 60-90% with zero behavior change. If rtk has no filter for a command,
it passes through unchanged — so it is always safe to use.

## Key Commands
```bash
# Git (59-80% savings)
rtk git status          rtk git diff            rtk git log

# Files & Search (60-75% savings)
rtk ls <path>           rtk read <file>         rtk grep <pattern>
rtk find <pattern>      rtk diff <file>

# Test (90-99% savings) — shows failures only
rtk pytest tests/       rtk cargo test          rtk test <cmd>

# Build & Lint (80-90% savings) — shows errors only
rtk tsc                 rtk lint                rtk cargo build
rtk prettier --check    rtk mypy                rtk ruff check

# Analysis (70-90% savings)
rtk err <cmd>           rtk log <file>          rtk json <file>
rtk summary <cmd>       rtk deps                rtk env

# GitHub (26-87% savings)
rtk gh pr view <n>      rtk gh run list         rtk gh issue list

# Infrastructure (85% savings)
rtk docker ps           rtk kubectl get         rtk docker logs <c>

# Package managers (70-90% savings)
rtk pip list            rtk pnpm install        rtk npm run <script>
```

## Rules
- In command chains, prefix each segment: `rtk git add . && rtk git commit -m "msg"`
- For debugging, use raw command without rtk prefix
- `rtk proxy <cmd>` runs command without filtering but tracks usage
<!-- /headroom:rtk-instructions -->

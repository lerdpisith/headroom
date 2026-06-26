# Progress

Single source of current state. Update at the end of every working session.
Format: newest entry on top.

## Active

- **Feature:** FEAT-000 (placeholder — replace with real work)
- **Status:** not started
- **Next step:** Define the first real feature in `feature_list.json`, then run `./init.sh`.

## Baseline (recorded by harness setup)

- Default branch: `main`; work branches off it.
- Verification gate: `make ci-precheck` ("if green, `git push` won't turn red") =
  `ci-precheck-rust` + `ci-precheck-python` + `ci-precheck-commitlint`.
- Conventional commits enforced (commitlint + release-please).
- **Real behavior proof** is mandatory on every behavior change (see `CONTRIBUTING.md`).
- Polyglot: Python (`headroom/`) + Rust core (`crates/`, `headroom._core`) + TS SDK (`sdk/`).

## Log

<!-- One entry per session. Template:
### YYYY-MM-DD — <feature id> — <one line>
- Did: <what changed>
- Verified: <command> → <result>
- Real behavior proof: <command run after patch + observed result, or "n/a — no behavior change">
- Next: <single next step>
-->

### 2026-06-26 — harness setup
- Did: Added agent harness — expanded `AGENTS.md` (RTK sentinel block preserved, lines 76–117)
  + added `feature_list.json`, `progress.md`, `session-handoff.md`, `init.sh`.
- Verified:
  - harness-creator structural audit → 100/100 (all five subsystems 5/5).
  - `feature_list.json` parses as valid JSON.
  - `make fmt-check` (cargo fmt --check) → exit 0 — confirms the Makefile/cargo path `init.sh` wraps.
  - `make ci-precheck-commitlint` → exit 0 — the harness commit passes the enforced conventional-commit gate.
  - NOT run (no product code in those languages changed; toolchain not provisioned here):
    `make ci-precheck-rust` full (clippy + cargo test, heavy), `make ci-precheck-python`
    and `make verify-rust-core` (need a venv + `maturin`, absent on this box). Run the full
    `./init.sh` / `make ci-precheck` once a venv+maturin are set up before any real feature push.
- Real behavior proof: n/a — harness scaffolding, no product behavior changed.
- Next: Replace FEAT-000 with the first real feature.

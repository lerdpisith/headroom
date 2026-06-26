# Session handoff

Fill this in at the end of a session so the next agent resumes without re-deriving context.
`progress.md` is the running log; this is the "start here next time" note.

## How to resume

1. Read `AGENTS.md` (routing + invariants), then this file, then `progress.md`.
2. Run `./init.sh` (= `make ci-precheck`) to confirm the baseline is still green.
3. Continue the **Current handoff** below.

## Current handoff

- **Last Updated:** 2026-06-26 — installed the agent harness.
- **Current Objective:** No feature in progress. `FEAT-000` is a placeholder.
- **Recommended Next Step:** Define the first real feature in `feature_list.json` (concrete
  scope + gate-verifiable done criteria), set it `in_progress` and as `active`, then implement it.
- **Watch out for:** the invariants in `AGENTS.md` — Real-behavior-proof required, no
  refactor-only PRs, deps need justification, keep the Rust core importable, conventional commits.
- **Open questions for the user:** none.

## Handoff template (copy for next session)

```
- Last Updated: <date> — <summary>
- Current Objective: <feature id> is <status>; gates <green/red>
- Recommended Next Step: <single next action>
- Watch out for: <gotcha or blocker>
- Open questions for the user: <none | ...>
```

#!/usr/bin/env bash
# Pre-push verification gate for headroom. Delegates to the project's own gate
# (the Makefile is the source of truth) rather than re-deriving commands.
#
# `make ci-precheck` mirrors GitHub Actions: if it is green, `git push` will not turn red.
# It runs three dimensions — run them individually when iterating:
#   make ci-precheck-rust        cargo fmt --check + clippy -D warnings + cargo test
#   make ci-precheck-python      smart_crusher-affected pytest set
#   make ci-precheck-commitlint  conventional commits since origin/main
#
# Prerequisites: active Python venv with maturin, a Rust toolchain, npx (Node 18+),
# and `git fetch origin main` so the commitlint gate has a base to diff against.
set -euo pipefail

cd "$(dirname "$0")"

make ci-precheck

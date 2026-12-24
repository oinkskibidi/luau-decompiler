#!/usr/bin/env bash
# Use exactly the same part definitions for planning, execution and verdict.
set -euo pipefail
cd tests
opts=(--fuzz1 "$FUZZ1" --fuzz2 "$FUZZ2" --fuzz3b "$FUZZ3B" --fuzz3a2 "$FUZZ3A2"
      --suite-shards "$SUITE_SHARDS" --robust-shards "$ROBUST_SHARDS" --skip "$SKIP")
if [[ -n "$FROZEN" ]]; then opts+=(--frozen "../$FROZEN"); fi
if [[ -n "${KNOWN:-}" ]]; then opts+=(--known "../$KNOWN"); fi
if [[ -n "$ROBUST_SUBSET" ]]; then opts+=(--robust-subset "$ROBUST_SUBSET"); fi
if [[ -n "${ROBUST_LANES:-}" ]]; then opts+=(--robust-lanes "$ROBUST_LANES"); fi
if [[ "$ROBUST" == false ]]; then opts+=(--no-robust); fi
exec python gate_r1.py "../$BUILD" "$TAG" "${opts[@]}" "$@"

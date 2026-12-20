#!/usr/bin/env bash
# Pass the Lean 4.8.0 executable as the first argument, or put lean on PATH.
set -euo pipefail
lean=${1:-lean}
cd "$(dirname "$0")"
"$lean" --version
for f in SlabStencil.lean DefectBlock.lean MixtureWitness.lean RobustBand.lean; do
  printf '\n==> %s\n' "$f"
  "$lean" "$f"
done

#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
lean --version
for f in DefectBlock.lean GuardStress.lean MixtureWitness.lean QuarterDeficit.lean RobustBand.lean SlabStencil.lean; do
    printf '\n=== %s ===\n' "$f"
    lean "$f"
done

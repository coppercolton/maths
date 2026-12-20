#!/usr/bin/env bash
set -euo pipefail
lean=${1:-lean}
cd "$(dirname "$0")"
"$lean" --version
for f in ProperSubspace.lean TailRepair.lean GramHoldout.lean; do
  printf '\n==> %s\n' "$f"
  "$lean" "$f"
done

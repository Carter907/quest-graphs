#!/usr/bin/env bash
set -euo pipefail

# Runs the archive's rules on one graph, or on every graph. It checks them all before it fails.
#
# Usage:
#   bash scripts/check-graphs.sh <path to quest> [name of the graph]

quest="$1"
name="${2:-}"
cd "$(dirname "${BASH_SOURCE[0]}")/.."

if [[ -n "$name" && ! -e "graphs/$name" ]]; then
  echo "$name was removed, so there is nothing to check"
  exit 0
fi

failed=0
for dir in graphs/${name:-*}/; do
  [[ -d "$dir" ]] || continue # there are no graphs yet
  echo "== ${dir%/}"
  "$quest" check --publish "${dir%/}" || failed=1
done
exit "$failed"

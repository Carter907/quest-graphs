#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C # so that a-z means only those letters

# Checks which files a pull request changes, and prints the name of the graph it changes, if any. It may change either
# one graph's folder, or files outside graphs/. Only a branch of this repository may do the second, not a fork.
#
# Usage:
#   bash scripts/check-changes.sh <base commit> <new commit> <fork: true or false>

base="$1"
head="$2"
fork="$3"

fail() {
  echo "error: $1" >&2
  exit 1
}

list="$(mktemp)"
trap 'rm -f "$list"' EXIT
# Without renames, a file that moves between folders counts as a change to both.
git diff --name-only --no-renames -z "$base" "$head" > "$list"

graph=""
others=0
while IFS= read -r -d '' file; do
  shown="$(printf '%q' "$file")"
  # graphs/.gitkeep only keeps the folder in Git, so it isn't part of a graph.
  if [[ "$file" != graphs/* || "$file" == graphs/.gitkeep ]]; then
    [[ "$fork" == false ]] || fail "$shown is outside graphs/. Change only your graph's folder, and open an issue about the rest."
    others=$((others + 1))
    continue
  fi
  rest="${file#graphs/}"
  name="${rest%%/*}"
  [[ "$rest" == */* ]] || fail "$shown isn't in a graph's folder. Put it in graphs/<name>/."
  [[ "$name" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]] ||
    fail "$shown is in a folder that can't be an address. Use lowercase letters, numbers and single hyphens, such as linear-algebra."
  [[ -z "$graph" || "$graph" == "$name" ]] ||
    fail "this changes two graphs, $graph and $name. Send one pull request for each. A graph's folder can't be renamed."
  graph="$name"
done < "$list"

[[ -n "$graph" || $others -gt 0 ]] || fail "this changes no files"
[[ -z "$graph" || $others -eq 0 ]] || fail "this changes the graph $graph and files outside graphs/. Send them separately."
echo "$graph"

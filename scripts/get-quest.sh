#!/usr/bin/env bash
set -euo pipefail

# Downloads the release of quest named in QUEST_VERSION for Linux, and refuses it if its checksum differs.
#
# Usage:
#   bash scripts/get-quest.sh <folder to put quest in>

dir="$1"
settings="$(dirname "${BASH_SOURCE[0]}")/../QUEST_VERSION"
version="$(sed -n 's/^version=//p' "$settings")"
sha256="$(sed -n 's/^sha256=//p' "$settings")"
if [[ ! "$version" =~ ^v[0-9]+\.[0-9]+\.[0-9]+(-rc\.[0-9]+)?$ || ! "$sha256" =~ ^[0-9a-f]{64}$ ]]; then
  echo "error: QUEST_VERSION needs a version such as v0.6.0, and the SHA-256 of its Linux download" >&2
  exit 1
fi

mkdir -p "$dir"
file="$dir/quest-linux-amd64.tar.gz"
curl -fsSL --retry 3 -o "$file" "https://github.com/Carter907/quest/releases/download/$version/quest-linux-amd64.tar.gz"
echo "$sha256  $file" | sha256sum --check --quiet
tar -xzf "$file" -C "$dir"
"$dir/quest" version

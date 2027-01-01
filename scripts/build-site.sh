#!/usr/bin/env bash
set -euo pipefail

# Builds study.qstweb.org from every graph, in the folder site/.
#
# Usage:
#   bash scripts/build-site.sh <path to quest>

quest="$1"
cd "$(dirname "${BASH_SOURCE[0]}")/.."

"$quest" build --library graphs --out site --allow-search
cp _headers site/

# Cloudflare's free plan allows 20,000 files: https://developers.cloudflare.com/workers/platform/limits/
count="$(find site -type f | wc -l)"
echo "The website has $count files"
if [[ $count -ge 15000 ]]; then
  echo "::warning::The website has $count files, and Cloudflare's free plan allows 20,000"
fi

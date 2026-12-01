#!/usr/bin/env bash
# Downloads the work from the old Squarespace site into ./work
#   npm run fetch
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p work
n=0
while read -r url; do
  [ -z "$url" ] && continue
  name=$(basename "$url" | sed 's/%28/(/g; s/%29/)/g' | tr '[:upper:]' '[:lower:]')
  if [ ! -s "work/$name" ]; then
    curl -fsSL "$url?format=original" -o "work/$name" && n=$((n+1)) || echo "failed: $url"
  fi
done < scripts/old-work-urls.txt
echo "downloaded $n new images → work/ ($(ls work | wc -l | tr -d ' ') total)"

#!/bin/bash
# Usage: set-launchjob-version.sh VERSION ARM64_SHA256 AMD64_SHA256
set -euo pipefail
formula=$(dirname "$0")/../Formula/launchjob.rb
[[ $1 =~ ^[0-9]+\.[0-9]+\.[0-9]+$ && $2 =~ ^[0-9a-f]{64}$ && $3 =~ ^[0-9a-f]{64}$ ]]
sed -E \
  -e "s|/download/v[0-9.]+/|/download/v$1/|" \
  -e "s/(arm: +)\"[0-9a-f]{64}\"/\1\"$2\"/" \
  -e "s/(intel: +)\"[0-9a-f]{64}\"/\1\"$3\"/" \
  "${formula}" >"${formula}.new"
mv "${formula}.new" "${formula}"

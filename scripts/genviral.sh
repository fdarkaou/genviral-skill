#!/usr/bin/env bash
# Thin wrapper around the genviral npm package.
# Install: npm install -g genviral
set -euo pipefail

SKILL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if ! command -v genviral >/dev/null 2>&1; then
  cat >&2 <<'EOF'
genviral CLI is not installed.

Install globally:
  npm install -g genviral
EOF
  exit 127
fi

export GENVIRAL_CONFIG="${GENVIRAL_CONFIG:-$SKILL_DIR/defaults.yaml}"

exec genviral "$@"

#!/usr/bin/env bash
set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Usage: ./setup-run.sh <model-name>"
  exit 1
fi

MODEL="$1"
TARGET="runs/${MODEL}"

mkdir -p "$TARGET"
cp SPEC.md ENVIRONMENT.json prompt.txt "$TARGET/"

echo "Created run directory: $TARGET"
echo "Start with: cd $TARGET && mammouth"

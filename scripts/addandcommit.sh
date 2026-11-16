#!/bin/bash
# Run cleanup, stage everything, commit (if anything changed) and push the current branch.
set -e

cd "$(dirname "${BASH_SOURCE[0]}")/.."
source ./scripts/cleanup.sh
git add .
git diff --cached --quiet || git commit -m "nc"
git push -u origin HEAD

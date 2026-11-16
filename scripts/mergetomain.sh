#!/bin/bash
# Merge the current branch into main, push, and stay on main.
set -e

cd "$(dirname "${BASH_SOURCE[0]}")/.."

TARGET=main
BRANCH=$(git rev-parse --abbrev-ref HEAD)

if [ "$BRANCH" = "$TARGET" ]; then
  echo "Already on $TARGET; nothing to merge."
  exit 1
fi

# Ignore dirty content inside submodules (e.g. max-sdk work-in-progress);
# it can't be committed from here and doesn't affect the merge.
if [ -n "$(git status --porcelain --ignore-submodules=dirty)" ]; then
  echo "Working tree has uncommitted changes. Commit or stash them first."
  exit 1
fi

git fetch origin
git checkout "$TARGET"
git pull --ff-only origin "$TARGET"
git merge --no-edit "$BRANCH"
git push origin "$TARGET"

echo "Merged $BRANCH into $TARGET and pushed. Now on $TARGET."

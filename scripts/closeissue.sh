#!/bin/bash
# Close the Gitea issue for the current branch (issue-<id>-...), then merge to main.
set -e

cd "$(dirname "${BASH_SOURCE[0]}")/.."

source ./scripts/addandcommit.sh 

BRANCH=$(git rev-parse --abbrev-ref HEAD)

if [[ "$BRANCH" =~ ^issue-([0-9]+) ]]; then
  ISSUE="${BASH_REMATCH[1]}"
else
  echo "Branch '$BRANCH' does not match 'issue-<id>-...'; cannot find issue id."
  exit 1
fi

tea comment "$ISSUE" "Fixed in branch \`$BRANCH\`."
tea issues close "$ISSUE"
echo "Closed issue #$ISSUE."

./scripts/mergetomain.sh

# Merge succeeded (set -e would have stopped us otherwise): drop the branch.
git branch -d "$BRANCH"
git push origin --delete "$BRANCH" || echo "Could not delete remote branch origin/$BRANCH."
echo "Deleted branch $BRANCH."

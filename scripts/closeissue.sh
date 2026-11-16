#!/bin/bash
# Close the Gitea issue for the current branch (issue-<id>-...), then merge to main.
set -e

cd /Users/badeand/dev/joue-pro-editor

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

"$(dirname "$0")/mergetomain.sh"

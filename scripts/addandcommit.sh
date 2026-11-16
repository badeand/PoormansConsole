cd /Users/badeand/dev/joue-pro-editor
source ./scripts/cleanup.sh 
git add .
git diff --cached --quiet || git commit -m "nc"
git push -u origin HEAD
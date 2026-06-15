#!/usr/bin/env bash
# Run this from inside the experiment-dashboard folder after editing REPO_NAME.
# Requires: gh CLI installed and authenticated (run `gh auth login` once).

set -euo pipefail

REPO_NAME="experiment-dashboard"        # change if you want a different repo name
VISIBILITY="public"                      # "public" or "private"; Pages on private needs a paid plan
GH_OWNER=""                              # leave blank to use your personal account, or set to "resultflow-ai" for the org

git init -b main
git add .
git commit -m "Initial commit: experiment dashboards"

if [ -n "$GH_OWNER" ]; then
  gh repo create "$GH_OWNER/$REPO_NAME" --"$VISIBILITY" --source=. --push
else
  gh repo create "$REPO_NAME" --"$VISIBILITY" --source=. --push
fi

# Enable Pages on main branch (root)
if [ -n "$GH_OWNER" ]; then
  REPO_FULL="$GH_OWNER/$REPO_NAME"
else
  GH_USER=$(gh api user --jq .login)
  REPO_FULL="$GH_USER/$REPO_NAME"
fi

gh api -X POST "repos/$REPO_FULL/pages" \
  -f "source[branch]=main" \
  -f "source[path]=/" || \
gh api -X PUT "repos/$REPO_FULL/pages" \
  -f "source[branch]=main" \
  -f "source[path]=/"

PAGES_HOST=$(echo "$REPO_FULL" | cut -d/ -f1)
PAGES_REPO=$(echo "$REPO_FULL" | cut -d/ -f2)

echo
echo "Deployed. Your URLs (allow 1-2 min for first build):"
echo "  https://${PAGES_HOST}.github.io/${PAGES_REPO}/"
echo "  https://${PAGES_HOST}.github.io/${PAGES_REPO}/dashboard.html"

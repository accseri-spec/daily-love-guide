#!/usr/bin/env bash
# Deploy the Daily Love bridge page to GitHub Pages.
# Run this once the repository exists (created by the user in the GitHub UI).
#
#   bash daily-love-guide/deploy.sh
#
# It pushes main, then tries to switch GitHub Pages on. If the Pages call is
# refused by the connection's permissions, finish it in the browser at:
#   https://github.com/accseri-spec/daily-love-guide/settings/pages
#   (Source: Deploy from a branch -> main -> / (root) -> Save)
set -euo pipefail
REPO="accseri-spec/daily-love-guide"
cd "$(dirname "$0")"

git add -A
git commit -m "Daily Love bridge page: copy and layout updates" >/dev/null 2>&1 || echo "no changes to commit"

if git remote get-url origin >/dev/null 2>&1; then
  git remote set-url origin "https://github.com/${REPO}.git"
else
  git remote add origin "https://github.com/${REPO}.git"
fi

git push -u origin main

echo "--- enabling Pages ---"
if gh api -X POST "repos/${REPO}/pages" \
     -f 'source[branch]=main' -f 'source[path]=/' >/dev/null 2>&1; then
  echo "Pages enabled from main / root"
else
  echo "Could not enable Pages from here (connection permission)."
  echo "Open https://github.com/${REPO}/settings/pages and choose main -> / (root)."
fi

echo "Site: https://accseri-spec.github.io/daily-love-guide/"

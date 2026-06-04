#!/usr/bin/env bash
# Sync pro-marketing-ads with upstream claude-ads.
# main mirrors upstream. The pro-marketing-ads branch carries the fork diff.
set -euo pipefail

BRANCH="pro-marketing-ads"

echo "==> Fetching upstream"
git fetch upstream --tags

echo "==> Fast-forwarding main"
git checkout main
git merge --ff-only upstream/main
git push origin main

echo "==> Rebasing $BRANCH onto main"
git checkout "$BRANCH"
if git rebase main; then
  echo "==> Rebase clean."
else
  echo "!! Rebase hit conflicts (expected only in the image files)."
  echo "   Resolve them, run: git rebase --continue, then continue with the manual steps below."
  exit 1
fi

echo ""
echo "Next, by hand:"
echo "  1. Bump the version in .claude-plugin/plugin.json (new upstream base plus -cs.N)"
echo "  2. Add an entry to CHANGELOG-creators-studio.md"
echo "  3. Smoke test: run /ads generate standalone and confirm a text-suppressed plate"
echo "  4. git push --force-with-lease origin $BRANCH"
echo "  5. git tag <version> && git push origin <version>"
echo "  6. Update the Outfit catalog marketplace.json and README row"

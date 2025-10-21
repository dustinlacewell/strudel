#!/bin/bash
set -e

echo "Updating gh-pages branch..."

# Store the current branch
CURRENT_BRANCH=$(git branch --show-current)

# Store the GitHub Action commit hash
echo "Finding GitHub Action commit..."
git checkout gh-pages
GH_ACTION_COMMIT=$(git log -1 --format=%H)

# Reset to fixes and recreate octopus merge
echo "Resetting to fixes branch..."
git reset --hard fixes

echo "Merging yjs-collab and save-load..."
if git merge yjs-collab --no-edit; then
    echo "Merge successful!"
else
    echo "Merge conflicts detected. Please resolve them and run:"
    echo "  git add ."
    echo "  git commit"
    echo "  git cherry-pick $GH_ACTION_COMMIT"
    echo "Then you can return to your original branch with: git checkout $CURRENT_BRANCH"
    exit 1
fi

# Cherry-pick the GitHub Action commit
echo "Adding GitHub Action commit back..."
git cherry-pick $GH_ACTION_COMMIT

echo "✓ gh-pages updated successfully!"
echo "Returning to $CURRENT_BRANCH..."
git checkout $CURRENT_BRANCH

echo "Done! You can now push gh-pages with: git push origin gh-pages --force-with-lease"

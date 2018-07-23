#!/bin/bash
set -e
# Description: Commit common files that are change constantly.

# Combine commits. Commit deletes first because a deleted file is a modified file too.
  git ls-files --deleted -z | xargs -r -0 git rm && git commit -m 'Note: commit deleted files.' || true
  git ls-files --modified -z | xargs -r -0 git commit -m 'Note: commit changed files.'
  git ls-files --others -z | xargs -r -0 git add && git commit -m 'Note: commit new files.' || true 
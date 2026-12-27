#!/usr/bin/env bash
set -euo pipefail

# Keep the commit timestamp aligned with the scheduled India-time run.
export TZ="Asia/Kolkata"

messages=(
  "Fixed a sneaky bug"
  "Implemented a cool feature"
  "Cleaned up the codebase"
  "Improved performance"
  "Refreshed project documentation"
  "Made a small maintenance update"
  "Polished the project"
  "Updated project activity log"
  "Improved project consistency"
)

random_index=$((RANDOM % ${#messages[@]}))
current_timestamp=$(date '+%B %d, %Y at %I:%M %p IST')

printf '## LAST UPDATED: %s\n' "$current_timestamp" > update.md

# Use the account email supplied for this repository. It must be verified
# on GitHub for commits to be attributed to the account.
git config user.name "Shivam Raghuvanshi"
git config user.email "raghuvanshishivam2006@gmail.com"

# Only stage the intended activity-log file.
git add -- update.md

# Exit cleanly if the file has not changed.
if git diff --cached --quiet; then
  echo "No changes to commit."
  exit 0
fi

git commit -m "${messages[$random_index]} on ${current_timestamp}"

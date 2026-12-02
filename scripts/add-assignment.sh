#!/bin/bash
# Add an assignment to 07-assignments, refresh its index, then commit and push.
# Usage: scripts/add-assignment.sh "/path/to/file.html" "Day 2 - exercise 1"
set -euo pipefail

SRC="${1:?Usage: $0 <file.html> <name without .html>}"
NAME="${2:?Usage: $0 <file.html> <name without .html>}"
REPO="$(cd "$(dirname "$0")/.." && pwd)"
DIR="$REPO/07-assignments"
DEST="$DIR/$NAME.html"
REMOTE_BLOB="https://github.com/Dufiboy/pm-final-project/blob/main/07-assignments"

if [ -e "$DEST" ]; then
  echo "Error: $DEST already exists. Choose another name." >&2
  exit 1
fi

cp "$SRC" "$DEST"

# Rebuild the index so each file has a code link and a rendered link.
{
  echo "# Assignments"
  echo
  echo "Click a file name to open it on GitHub. Click **View rendered** to see the page as it looks."
  echo
  for f in "$DIR"/*.html "$DIR"/*.md; do
    [ -e "$f" ] || continue
    base="$(basename "$f")"
    [ "$base" = "ASSIGNMENTS.md" ] && continue
    enc="${base// /%20}"
    title="${base%.*}"
    if [ "${base##*.}" = "html" ]; then
      echo "- [$title](./$enc) · [View rendered](https://htmlpreview.github.io/?$REMOTE_BLOB/$enc)"
    else
      echo "- [$title](./$enc)"
    fi
  done
} > "$DIR/ASSIGNMENTS.md"

cd "$REPO"
git add 07-assignments
git commit -m "Add $NAME to 07-assignments

Co-Authored-By: Claude Haiku 5.5 <noreply@anthropic.com>"
git push
echo "Done. Open: https://github.com/Dufiboy/pm-final-project/tree/main/07-assignments"

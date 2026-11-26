#!/bin/sh
# Opens this sandbox in the browser (macOS and Linux). Windows: preview.bat.
# Uses the same server as `npm run view` on port 5173. It never starts a second one.
PROJECT_NAME="$(basename "$(dirname "$(cd "$(dirname "$0")" && pwd)")")"
REPO_ROOT="$(cd "$(dirname "$0")/../../.." && pwd)"
URL="http://localhost:5173/projects/$PROJECT_NAME/preview/"
if curl -s -o /dev/null "http://localhost:5173"; then
  echo "Server already running. Opening $URL"
else
  echo "Server not running. Starting it from $REPO_ROOT"
  (cd "$REPO_ROOT" && npm run view &)
  sleep 3
fi
if command -v open >/dev/null 2>&1; then open "$URL"; elif command -v xdg-open >/dev/null 2>&1; then xdg-open "$URL"; else echo "Open $URL"; fi

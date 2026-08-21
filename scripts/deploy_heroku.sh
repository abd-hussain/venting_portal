#!/usr/bin/env bash
# Deploy Venting Admin Portal to Heroku (container stack).
# Usage:
#   ./scripts/deploy_heroku.sh
#   APP_NAME=my-portal ./scripts/deploy_heroku.sh
#   BASE_URL=https://other-api.herokuapp.com ./scripts/deploy_heroku.sh
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

APP_NAME="${APP_NAME:-venting-admin-portal}"
BASE_URL="${BASE_URL:-https://venting-3a5ebaed4621.herokuapp.com}"
REMOTE="${HEROKU_REMOTE:-heroku}"

if ! command -v heroku >/dev/null 2>&1; then
  echo "Heroku CLI is required. Install: https://devcenter.heroku.com/articles/heroku-cli"
  exit 1
fi

if ! heroku auth:whoami >/dev/null 2>&1; then
  echo "Not logged in to Heroku. Run: heroku login"
  exit 1
fi

if ! heroku apps:info -a "$APP_NAME" >/dev/null 2>&1; then
  echo "Creating Heroku app: $APP_NAME (container stack)"
  heroku create "$APP_NAME" --stack container
else
  echo "Using existing Heroku app: $APP_NAME"
  heroku stack:set container -a "$APP_NAME" >/dev/null || true
fi

if ! git remote get-url "$REMOTE" >/dev/null 2>&1; then
  heroku git:remote -a "$APP_NAME" -r "$REMOTE"
else
  echo "Git remote '$REMOTE' already configured: $(git remote get-url "$REMOTE")"
fi

# Rebuild with API host baked into the Flutter web bundle (dart-define).
# Heroku container builds use the Dockerfile ARG BASE_URL.
export DOCKER_DEFAULT_PLATFORM="${DOCKER_DEFAULT_PLATFORM:-linux/amd64}"

BRANCH="$(git rev-parse --abbrev-ref HEAD)"
echo "Pushing $BRANCH → $REMOTE main (BASE_URL=$BASE_URL)"
echo "Note: override API URL by rebuilding with:"
echo "  heroku container:push web -a $APP_NAME --arg BASE_URL=$BASE_URL"
echo "  or edit Dockerfile ARG / rebuild via git push after changing default."

git push "$REMOTE" "HEAD:main"

echo
echo "Open: https://${APP_NAME}.herokuapp.com"
heroku open -a "$APP_NAME" || true

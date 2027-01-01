#!/usr/bin/env bash
# Packages a finished `next build` into ./deploy, ready to run without installing anything.
#
# The app lives in deploy/app, next to a package.json with no dependencies. If Azure
# still runs its own `npm install` on deploy, there is nothing for it to install, and
# it leaves app/node_modules alone.
set -euo pipefail
cd "$(dirname "$0")/.."

rm -rf deploy
mkdir -p deploy
cp -R .next/standalone deploy/app
rm -rf deploy/app/public deploy/app/.next/static
cp -R public deploy/app/public
cp -R .next/static deploy/app/.next/static

# HOSTNAME is set because containers default it to their own id, which the server would bind to.
cat > deploy/package.json <<'JSON'
{
  "name": "visharad-app-deploy",
  "version": "1.0.0",
  "private": true,
  "scripts": {
    "start": "HOSTNAME=0.0.0.0 node app/server.js"
  }
}
JSON

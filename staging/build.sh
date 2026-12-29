#!/bin/sh
# Copies the app and points the copy at the staging database, with staging's own icon. insession/ itself is never changed.
set -e
cd "$(dirname "$0")"
rm -rf site
cp -R ../insession site
cp connection.json site/connection.json
cp icons/* site/
printf '/*\n  X-Robots-Tag: noindex\n' > site/_headers

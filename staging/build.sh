#!/bin/sh
# Copies the app and points the copy at the staging database. insession/ itself is never changed.
set -e
cd "$(dirname "$0")"
rm -rf site
cp -R ../insession site
cp connection.json site/connection.json
printf '/*\n  X-Robots-Tag: noindex\n' > site/_headers

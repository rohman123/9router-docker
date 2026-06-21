#!/bin/bash
# Setup script: copy 9router source ke docker build context
# Jalankan SEBELUM docker compose build

set -e

SRC="/usr/lib/node_modules/9router"
DST="/home/ubuntu/9router-docker"

echo ">> Copying 9router source..."
rm -rf "$DST/app"
cp -r "$SRC" "$DST/app"

echo ">> Removing unnecessary files to reduce image size..."
rm -rf "$DST/app/.next-cli-build" 2>/dev/null
rm -rf "$DST/app/node_modules" 2>/dev/null
rm -rf "$DST/app/hooks" 2>/dev/null
rm -rf "$DST/app/cli.js" 2>/dev/null

echo ">> Done. Run: cd $DST && docker compose build"

#!/bin/sh
# Build File Browser for big-endian MIPS boxes (e.g. FRITZ!Box 7560, 7590).
# Needs: git, Node.js 22+, corepack (pnpm), Go 1.25+.  Output: ./filebrowser
set -eu
VERSION=${VERSION:-2.63.23}
OUT=$(pwd)/filebrowser
WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT

git clone -q --depth 1 --branch "v$VERSION" https://github.com/filebrowser/filebrowser.git "$WORK/src"
cd "$WORK/src/frontend"
corepack pnpm install --frozen-lockfile
corepack pnpm run build
cd ..
CGO_ENABLED=0 GOOS=linux GOARCH=mips GOMIPS=softfloat go build -trimpath \
    -ldflags "-s -w -X github.com/filebrowser/filebrowser/v2/version.Version=$VERSION" -o "$OUT" .
ls -l "$OUT"

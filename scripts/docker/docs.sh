#!/bin/sh
set -e

cd /"${THEME_NAME}"/exampleSite

echo "🔄 Syncing Hugo module dependencies..."
hugo mod npm pack --theme "${THEME_NAME}" --themesDir ../..

echo "📦 Installing dependencies..."
bun install --linker hoisted
export PATH="$PWD/node_modules/.bin:${PATH}"

echo "🏗️ Building documentation site..."
hugo \
    --minify \
    --buildDrafts \
    --theme "${THEME_NAME}" \
    --themesDir ../..

echo "✅ Site built to exampleSite/public/"

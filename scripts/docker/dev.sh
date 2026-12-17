#!/bin/sh
set -e

cd /"${THEME_NAME}"/exampleSite

echo "🔄 Syncing Hugo module dependencies..."
hugo mod npm pack --theme "${THEME_NAME}" --themesDir ../..

echo "📦 Installing npm dependencies..."
npm install --no-audit --no-fund

echo "🚀 Starting Hugo development server..."
hugo server \
    --bind 0.0.0.0 \
    --buildDrafts \
    --theme "${THEME_NAME}" \
    --themesDir ../.. \
    --disableFastRender

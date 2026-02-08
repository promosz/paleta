#!/bin/bash
set -euo pipefail

# Only run in remote (web) environment
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

cd "$CLAUDE_PROJECT_DIR"

# Install npm dependencies, skipping postinstall scripts that may fail
# (supabase CLI postinstall tries to download binaries from GitHub)
npm install --ignore-scripts

# Fix esbuild platform binary for Linux (node_modules may come from macOS)
npm rebuild esbuild

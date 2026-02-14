#!/bin/bash
set -euo pipefail

# Only run in remote (web) sessions
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

cd "$CLAUDE_PROJECT_DIR"

# Install Rust dependencies (fetch crates for cargo test / cargo clippy)
cargo fetch

# Install Node.js dependencies for the TypeScript client
npm install --prefix client

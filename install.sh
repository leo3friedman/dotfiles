#!/usr/bin/env bash
set -euo pipefail

if ! command -v npm >/dev/null 2>&1; then
  echo "npm is required to install Claude Code and Gemini CLI." >&2
  exit 1
fi

if ! command -v claude >/dev/null 2>&1; then
  npm install --global @anthropic-ai/claude-code
fi

if ! command -v gemini >/dev/null 2>&1; then
  npm install --global @google/gemini-cli
fi

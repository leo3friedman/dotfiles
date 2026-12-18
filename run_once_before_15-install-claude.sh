#!/bin/sh
# Claude Code native install (~/.local/bin/claude).
set -eu
[ -x "$HOME/.local/bin/claude" ] || curl -fsSL https://claude.ai/install.sh | bash

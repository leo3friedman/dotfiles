#!/bin/sh
# Tailscale from its official repo (system daemon, so not managed by mise).
# Log in afterwards by hand: sudo tailscale up --ssh
set -eu
[ "$(uname -s)" = Linux ] || exit 0  # macOS: the Tailscale app, from 01-homebrew
command -v tailscale >/dev/null && exit 0
curl -fsSL https://tailscale.com/install.sh | sh

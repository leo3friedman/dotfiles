#!/bin/sh
# Tailscale from its official repo (system daemon, so not managed by mise).
# Log in afterwards by hand: sudo tailscale up --ssh
set -eu
command -v tailscale >/dev/null && exit 0
curl -fsSL https://tailscale.com/install.sh | sh

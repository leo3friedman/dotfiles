#!/bin/sh
# Tailscale from its official repo (system daemon, so not managed by mise).
# Log in afterwards by hand: sudo tailscale up
# (SSH goes through openssh-server with keys, not Tailscale SSH.)
set -eu
command -v tailscale >/dev/null && exit 0
curl -fsSL https://tailscale.com/install.sh | sh

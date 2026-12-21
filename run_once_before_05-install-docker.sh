#!/bin/sh
# Docker Engine from Docker's official repo (needed for the headless browser).
# Joining the docker group takes effect at next login.
set -eu
command -v docker >/dev/null || curl -fsSL https://get.docker.com | sh
sudo usermod -aG docker "$(id -un)"

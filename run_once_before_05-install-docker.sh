#!/bin/sh
# Docker Engine from Docker's official repo (needed for the headless browser).
set -eu
command -v docker >/dev/null && exit 0
curl -fsSL https://get.docker.com | sh

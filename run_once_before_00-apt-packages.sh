#!/bin/sh
# Base system packages (Debian/Ubuntu). Runs once per machine.
set -eu
command -v apt-get >/dev/null || { echo "apt-get not found, skipping system packages"; exit 0; }
SUDO=""; [ "$(id -u)" -eq 0 ] || SUDO="sudo"
$SUDO apt-get update
$SUDO apt-get install -y \
  build-essential curl wget git gh unzip zip jq ripgrep fd-find tmux htop ca-certificates

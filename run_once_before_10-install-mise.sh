#!/bin/sh
# Install mise (tool/runtime version manager) if it isn't there yet.
set -eu
[ -x "$HOME/.local/bin/mise" ] || curl -fsSL https://mise.run | sh

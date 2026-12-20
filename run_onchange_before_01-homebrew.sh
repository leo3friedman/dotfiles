#!/bin/sh
# macOS packages from Homebrew. Re-runs whenever this file changes.
set -eu
[ "$(uname -s)" = Darwin ] || exit 0

brew_bin() {
  for b in /opt/homebrew/bin/brew /usr/local/bin/brew; do
    [ -x "$b" ] && { echo "$b"; return 0; }
  done
  return 1
}
BREW=$(brew_bin) || {
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  BREW=$(brew_bin)
}

"$BREW" install gh jq ripgrep fd tmux htop wget

# Apps: skip any already in /Applications (App Store or manual installs).
install_app() { # <cask> <app name>
  [ -d "/Applications/$2.app" ] || "$BREW" install --cask "$1"
}
install_app tailscale-app "Tailscale"
install_app google-chrome "Google Chrome"  # used by the Playwright browser MCP

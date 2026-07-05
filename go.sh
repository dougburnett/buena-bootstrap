#!/bin/bash
# Buena Mac bootstrap — run this one command on a brand-new Mac:
#
#   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/dougburnett/buena-bootstrap/main/go.sh)"
#
# It installs Homebrew and the GitHub CLI, walks you through GitHub login,
# then downloads and runs the (private) Buena setup repo.
set -uo pipefail

echo ""
echo "  Buena Mac bootstrap 🏠"
echo ""

# 1. Homebrew (also installs the Xcode Command Line Tools / git)
if ! command -v brew &>/dev/null && [ ! -x /opt/homebrew/bin/brew ] && [ ! -x /usr/local/bin/brew ]; then
  echo "==> Installing Homebrew (you'll be asked for your Mac password)"
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
[ -x /opt/homebrew/bin/brew ] && eval "$(/opt/homebrew/bin/brew shellenv)"
[ -x /usr/local/bin/brew ] && eval "$(/usr/local/bin/brew shellenv)"
if ! command -v brew &>/dev/null; then
  echo "Homebrew didn't install cleanly — re-run this command and try again."
  exit 1
fi

# 2. GitHub CLI + login (opens a browser; use your GitHub account —
#    it must have been given access to the Buena setup repo)
command -v gh &>/dev/null || brew install gh
if ! gh auth status &>/dev/null; then
  echo "==> Logging into GitHub — follow the browser prompts"
  gh auth login --hostname github.com --git-protocol https --web
fi

# 3. Get the private setup repo and run it
if [ ! -d "$HOME/buena-mac-setup" ]; then
  echo "==> Downloading the Buena setup"
  gh repo clone dougburnett/buena-mac-setup "$HOME/buena-mac-setup" || {
    echo "Couldn't access the setup repo — ask Doug to add your GitHub account as a collaborator."
    exit 1
  }
else
  git -C "$HOME/buena-mac-setup" pull --quiet 2>/dev/null || true
fi

cd "$HOME/buena-mac-setup"
exec ./install.sh

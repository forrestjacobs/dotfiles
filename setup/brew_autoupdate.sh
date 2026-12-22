#!/usr/bin/env bash
set -euo pipefail

describe() {
  echo "Homebrew Autoupdate"
}

check() {
  if command -v brew &> /dev/null && command -v launchctl &> /dev/null; then
    launchctl list | grep -q "com.github.domt4.homebrew-autoupdate"
  fi
}

fix() {
  brew autoupdate start --cleanup --immediate
}

#!/usr/bin/env bash
set -euo pipefail

brewfile="${CHEZMOI_WORKING_TREE}/Brewfile"

describe() {
  echo "Homebrew bundle"
}

check() {
  if command -v brew &> /dev/null; then
    brew bundle check --file "${brewfile}" --no-upgrade &> /dev/null
  fi
}

fix() {
  brew bundle --file "${brewfile}" --no-upgrade
}

#!/usr/bin/env bash
set -euo pipefail

describe() {
  echo "GitHub CLI"
}

check() {
  if command -v git &> /dev/null; then
    [[ "$(git config --global credential.https://github.com.helper)" == *"gh auth git-credential"* ]]
  fi
}

fix() {
  if ! command -v gh &> /dev/null; then
    dot_setup brew
    brew install gh
  fi
  gh auth login
  gh auth setup-git
}

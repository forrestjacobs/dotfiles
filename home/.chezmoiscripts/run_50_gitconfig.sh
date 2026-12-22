#!/usr/bin/env bash
set -euo pipefail

if ! command -v git &>/dev/null; then
  exit 0
fi

git_config_nice() {
  if ! git config --global "$1" &>/dev/null; then
    git config --global "$1" "$2"
  fi
}

git_config() {
  if [[ $(git config --global "$1") != "$2" ]]; then
    git config --global "$1" "$2"
  fi
}

if [ ! -f "${HOME}/.gitconfig" ] && [ ! -f "${HOME}/.config/git/config" ]; then
  mkdir -p "${HOME}/.config/git"
  touch "${HOME}/.config/git/config"
fi

git_config_nice user.name "Forrest Jacobs"
git_config_nice user.email forrestjacobs@gmail.com
git config --global init.defaultBranch main
git config --global pull.ff only

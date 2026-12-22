#!/usr/bin/env bash
set -euo pipefail

plist="com.googlecode.iterm2.plist"

if ! command -v defaults &>/dev/null || ! defaults read "$plist" &>/dev/null; then
  exit 0
fi

[[ $(defaults read "$plist" PrefsCustomFolder) = "${CHEZMOI_WORKING_TREE:?}/iterm" ]] || defaults write "$plist" PrefsCustomFolder -string "${CHEZMOI_WORKING_TREE:?}/iterm"
[[ $(defaults read "$plist" LoadPrefsFromCustomFolder) = "1" ]] || defaults write "$plist" LoadPrefsFromCustomFolder -bool true

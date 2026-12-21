#!/usr/bin/env bash
set -euo pipefail

describe() {
  echo "Touch ID sudo"
}

check() {
  if [[ "$(uname)" == "Darwin" ]]; then
    [ -f /etc/pam.d/sudo_local ]
  fi
}

fix() {
  echo "auth sufficient pam_tid.so" | sudo tee "/etc/pam.d/sudo_local"
}

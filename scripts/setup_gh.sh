#!/bin/bash -eu

install_extension() {
  if gh extension list | awk -F'\t' '{print $2}' | grep -qx "$1"; then
    echo "    $1 (already installed)"
    return 0
  fi
  gh extension install "$1"
}

install_extension seachicken/gh-poi
install_extension github/gh-actions-lock
install_extension github/gh-pr-artifact
install_extension github/gh-stack

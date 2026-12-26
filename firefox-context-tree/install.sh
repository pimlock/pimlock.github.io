#!/bin/sh
# Context Tree has moved. This runs the install script from its new address, with the same options:
#   curl -fsSL https://pimlock.github.io/context-tree/install.sh | sh
set -eu

main() {
  script=https://pimlock.github.io/context-tree/install.sh
  # Scripts from before the move look for releases under the old name.
  CONTEXT_TREE_RELEASES="${CONTEXT_TREE_RELEASES:-https://github.com/pimlock/context-tree/releases}"
  export CONTEXT_TREE_RELEASES
  work="$(mktemp -d)"
  trap 'rm -rf "$work"' EXIT INT TERM
  if command -v curl >/dev/null; then
    curl -fsSL --proto '=https' --tlsv1.2 -o "$work/install.sh" "$script"
  elif command -v wget >/dev/null; then
    wget -q -O "$work/install.sh" "$script"
  else
    echo "install.sh: needs curl or wget." >&2
    exit 1
  fi
  sh "$work/install.sh" "$@"
}

main "$@"

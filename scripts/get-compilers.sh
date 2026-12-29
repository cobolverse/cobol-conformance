#!/usr/bin/env bash
# Fetch and build the compilers no package manager has, into deps/:
#
#   scripts/get-compilers.sh              # all of them
#   scripts/get-compilers.sh ferrobol     # or only the ones you name
#
#   cobol2rust, ferrobol, ourobol,
#   cobasm                          the newest commit on main
#   gnucobol4                       Debian's snapshot, unpacked, because it
#                                   can't be installed next to gnucobol3
#
# Needs git, make, a C compiler, cargo, and gcobol-16 to bootstrap ourobol.
# gnucobol4 needs an x86-64 Debian or Ubuntu.
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p deps

checkout() {
  if [ -d "deps/$1/.git" ]; then
    git -C "deps/$1" fetch -q --depth 1 origin main
    git -C "deps/$1" checkout -q --detach FETCH_HEAD
  else
    git clone -q --depth 1 "https://github.com/cobolverse/$1" "deps/$1"
  fi
}

get_cobol2rust() {
  checkout cobol2rust
  deps/cobol2rust/tools/get-cobfront.sh
}

get_ferrobol() {
  checkout ferrobol
  # Its rust-toolchain.toml names a Windows toolchain; this takes precedence.
  RUSTUP_TOOLCHAIN=stable cargo build --release --manifest-path deps/ferrobol/Cargo.toml
}

get_ourobol() {
  checkout ourobol
  make -C deps/ourobol
}

get_cobasm() {
  checkout cobasm
}

get_gnucobol4() {
  local debs
  debs=$(mktemp -d)
  # shellcheck disable=SC2064
  trap "rm -rf '$debs'" EXIT
  (cd "$debs" && apt-get download gnucobol4 libcob5t64 libcob5-dev)
  for deb in "$debs"/*.deb; do
    dpkg-deb -x "$deb" deps/gnucobol4
  done
}

if [ $# -eq 0 ]; then
  set -- gnucobol4 cobol2rust ferrobol ourobol cobasm
fi
for name in "$@"; do
  if ! declare -F "get_$name" >/dev/null; then
    echo "get-compilers: no compiler called $name" >&2
    exit 2
  fi
  echo "get-compilers: $name"
  (set -e; "get_$name")
done

#!/bin/bash
# Installs the tools that vcpkg needs. Usage: install-deps.sh <architecture to build for>
set -euo pipefail

if [ "$(uname)" = Darwin ]; then
  brew install autoconf autoconf-archive automake libtool nasm
  exit
fi

packages=(
  autoconf autoconf-archive automake bison build-essential ca-certificates curl flex git gperf
  libltdl-dev libtool nasm pkg-config python3 python3-venv unzip zip
)
if [ "$1" = x86 ]; then
  packages+=(g++-multilib)
fi

export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install --yes --no-install-recommends "${packages[@]}"

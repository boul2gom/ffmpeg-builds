#!/bin/bash
# Installs the tools that vcpkg needs. Usage: install-deps.sh <architecture to build for>
set -euo pipefail

if [ "$(uname)" = Darwin ]; then
  brew install autoconf autoconf-archive automake libtool nasm
  exit
fi

packages=(
  autoconf autoconf-archive automake bison build-essential ca-certificates curl flex g++-12 git gperf
  libltdl-dev libtool nasm pkg-config python3 python3-venv unzip zip
)
if [ "$1" = x86 ]; then
  packages+=(g++-multilib g++-12-multilib)
fi

export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install --yes --no-install-recommends "${packages[@]}"

# x265 needs a newer compiler than the default one of Ubuntu 22.04 (11) on arm64
update-alternatives --install /usr/bin/gcc gcc /usr/bin/gcc-12 100 --slave /usr/bin/g++ g++ /usr/bin/g++-12

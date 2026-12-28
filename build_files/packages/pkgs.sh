#!/usr/bin/env bash

set -eoux pipefail

dnf remove -y \
    fish \
    zsh

# some bullshit to get nbfc working past 44
dnf install -y --allowerasing \
    lua5.4-libs \
    openssl3-devel \
    openssl3-libs

dnf config-manager enable \
    fedora-multimedia \
    terra

echo "priority=1" | tee -a /usr/share/dnf5/repos.d/terra.repo

dnf install -y \
    https://github.com/nbfc-linux/nbfc-linux/releases/download/0.5.4/fedora-44-nbfc-linux-0.5.4-1.x86_64.rpm \
    mangohud \
    scx-scheds-nightly \
    scx-tools \
    steam \
    waydroid

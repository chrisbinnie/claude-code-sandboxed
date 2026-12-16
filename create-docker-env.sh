#!/bin/bash

# Copyright (C) 2026 Chris Binnie - chrisbinnie.com
# SPDX-License-Identifier: GPL-3.0-only
# Additional term under GPLv3 section 7(b): see README.md

# Run as root to get expected results 

# See the README to install the CE version of Docker Engine
# Docker CE 28 or newer must already be installed
V=$(docker version --format '{{.Server.Version}}')
if [[ ${V%%.*} -lt 28 ]]; then
    echo "Docker 28 or newer is needed for the isolated network. Found: $V"
    exit 1
fi

# Install the acl package on Debian derivatives
apt install -y acl

if [[ -e /etc/docker/daemon.json && ! -e /etc/docker/daemon.json.bak ]]; then
    cp /etc/docker/daemon.json /etc/docker/daemon.json.bak
fi

# Set up user namespaces

echo '{"userns-remap": "default"}' | sudo tee /etc/docker/daemon.json

systemctl restart docker

grep dockremap /etc/subuid

# Set ACL on working directory - change workspace directory path three times in repo (inc. twice below) where needed
# 101000 = dockremap's first ID in /etc/subuid (printed above) + 1000 for the container's "agent" user
# If yours doesn't start at 100000, change both 101000s below and re-run, e.g. 165536 + 1000 = 166536

setfacl -R -m u:101000:rwX -m d:u:101000:rwX /home/chris/claude-projects/sandbox-tests

getfacl /home/chris/claude-projects/sandbox-tests

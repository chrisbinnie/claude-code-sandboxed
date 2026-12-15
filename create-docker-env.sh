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

setfacl -R -m u:101000:rwX -m d:u:101000:rwX /home/chris/claude-projects/sandbox-tests

getfacl /home/chris/claude-projects/sandbox-tests

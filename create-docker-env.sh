#!/bin/bash

# Copyright (C) 2026 Chris Binnie - chrisbinnie.com
# SPDX-License-Identifier: GPL-3.0-only
# Additional term under GPLv3 section 7(b): see README.md

# Install docker.io and the acl package on Debian derivatives

apt install -y docker.io acl

if [[ -e /etc/docker/daemon.json && ! -e /etc/docker/daemon.json.bak ]]; then
    cp /etc/docker/daemon.json /etc/docker/daemon.json.bak
fi

# Set up user namespaces

echo '{"userns-remap": "default"}' | sudo tee /etc/docker/daemon.json

systemctl restart docker

grep dockremap /etc/subuid

# Set ACL on working directory - change workspace directory path threes times in repo (twice below) where needed

setfacl -R -m u:101000:rwX -m d:u:101000:rwX /home/chris/claude-projects/sandbox-tests

getfacl /home/chris/claude-projects/sandbox-tests

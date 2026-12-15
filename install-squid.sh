#!/bin/bash

# Copyright (C) 2026 Chris Binnie - chrisbinnie.com
# SPDX-License-Identifier: GPL-3.0-only
# Additional term under GPLv3 section 7(b): see README.md

# Debian derivatives

apt install squid -y

systemctl disable --now squid

ss -ltnp | grep 3128

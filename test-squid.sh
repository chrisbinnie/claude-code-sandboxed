#!/bin/bash

# Copyright (C) 2026 Chris Binnie - chrisbinnie.com
# SPDX-License-Identifier: GPL-3.0-only
# Additional term under GPLv3 section 7(b): see README.md

# Proxy off gives Network unreachable or a timeout 

docker run --rm --network claude-int claude-cli \
curl -sS -o /dev/null --max-time 5 https://www.chrisbinnie.com

# Not in proxy ACL should give CONNECT tunnel failed, response 403

docker run --rm --network claude-int -e HTTPS_PROXY=http://proxy:3128 claude-cli \
curl -sS -o /dev/null --max-time 5 https://www.chrisbinnie.com

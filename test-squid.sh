#!/bin/bash

# Proxy off gives Network unreachable or a timeout 

docker run --rm --network claude-int claude-cli \
curl -sS -o /dev/null --max-time 5 https://www.chrisbinnie.com

# Not in proxy ACL should give CONNECT tunnel failed, response 403

docker run --rm --network claude-int -e HTTPS_PROXY=http://proxy:3128 claude-cli \
curl -sS -o /dev/null --max-time 5 https://www.chrisbinnie.com

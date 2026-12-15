#!/bin/bash

#### Run as root & ensure “squid.conf” file is in the local directory at start-up time

docker network create --internal \
  -o com.docker.network.bridge.gateway_mode_ipv4=isolated claude-int

docker network create claude-ext

docker run --restart unless-stopped -d --name proxy --network claude-ext -p 127.0.0.1:3128:3128 \
-v "$PWD/squid.conf:/etc/squid/squid.conf:ro" ubuntu/squid

docker network connect claude-int proxy
# (empty output denotes success)

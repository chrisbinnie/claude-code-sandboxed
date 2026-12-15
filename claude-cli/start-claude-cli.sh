#!/bin/bash

#### Copy the Dockerfile into your current directory, run as root

# Build the custom container image
docker build -t claude-cli .

#### Run the restricted container
docker run -it --rm --network claude-int \
--cap-drop ALL --security-opt no-new-privileges \
--read-only --tmpfs /tmp:rw,nosuid,size=500m \
--pids-limit 600 --memory 4g --memory-swap 4g --cpus 2 \
-v claude-home:/home/agent \
-e HTTPS_PROXY=http://proxy:3128 -e HTTP_PROXY=http://proxy:3128 \
-v /home/chris/claude-projects/sandbox-tests:/workspace \
claude-cli claude

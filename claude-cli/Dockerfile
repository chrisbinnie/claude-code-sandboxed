# Copyright (C) 2026 Chris Binnie - chrisbinnie.com
# SPDX-License-Identifier: GPL-3.0-only
# Additional term under GPLv3 section 7(b): see README.md

FROM debian:12-slim

RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl git \
&& install -d -m 0755 /etc/apt/keyrings \
&& curl -fsSL https://downloads.claude.ai/keys/claude-code.asc -o /etc/apt/keyrings/claude-code.asc \
&& echo "deb [signed-by=/etc/apt/keyrings/claude-code.asc] https://downloads.claude.ai/claude-code/apt/stable stable main" > /etc/apt/sources.list.d/claude-code.list \
&& apt-get update && apt-get install -y claude-code \
&& rm -rf /var/lib/apt/lists/* \
&& useradd -m -u 1000 agent

RUN git config --system --add safe.directory /workspace

USER agent

WORKDIR /workspace

ENV DISABLE_TELEMETRY=1 DISABLE_AUTOUPDATER=1

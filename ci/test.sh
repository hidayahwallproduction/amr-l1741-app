#!/usr/bin/env bash
set -euo pipefail
mkdir -p /tmp/tools
export PATH="/tmp/tools:/tmp/tools/go/bin:$PATH"
curl -fsSL https://go.dev/dl/go1.23.4.linux-amd64.tar.gz | tar -xz -C /tmp/tools
curl -fsSL https://github.com/gotestyourself/gotestsum/releases/download/v1.13.0/gotestsum_1.13.0_linux_amd64.tar.gz | tar -xz -C /tmp/tools gotestsum
curl -fsSL -o /tmp/tools/bktest https://github.com/buildkite/bktest/releases/download/v3.10.0/bktest_3.10.0_linux_amd64
chmod +x /tmp/tools/bktest
bktest run

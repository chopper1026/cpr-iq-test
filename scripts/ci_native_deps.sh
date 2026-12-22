#!/usr/bin/env bash
set -euo pipefail
[[ ${RUNNER_OS:?run this on a GitHub-hosted runner} == Linux ]]
sudo apt-get update -qq
sudo apt-get install -y postgresql redis-server
echo "$(pg_config --bindir)" >> "$GITHUB_PATH"

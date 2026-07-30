#!/usr/bin/env bash
set -euo pipefail
setup-autoeval-repo
cd /workspace/factory-mono
base_sha=50e063198e0faa2bc77aa817a1670c919150595b
final_sha=8f3248face18e389feb2618ad4df173ab3ccf1aa
git fetch --no-tags --depth=1 origin "$final_sha" || git fetch --no-tags origin "$final_sha"
if [ -n 'packages/daemon-core/src/automations/poller.test.ts packages/daemon-core/src/automations/poller.ts packages/logging/src/metrics/enums.ts' ]; then
  git diff --binary "$base_sha" "$final_sha" -- packages/daemon-core/src/automations/poller.test.ts packages/daemon-core/src/automations/poller.ts packages/logging/src/metrics/enums.ts | git apply
else
  git diff --binary "$base_sha" "$final_sha" | git apply
fi

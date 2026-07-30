#!/usr/bin/env bash
set -euo pipefail
setup-autoeval-repo
cd /workspace/factory-mono
base_sha=82290edd1903d7b6aa512a9d6b558ee398cdc99b
final_sha=28640116c82a80945ec2e2f6c93fe6265ff1d265
git fetch --no-tags --depth=1 origin "$final_sha" || git fetch --no-tags origin "$final_sha"
if [ -n 'packages/common/src/feature-flags/constants.ts packages/utils/src/llm/index.test.ts packages/utils/src/llm/model-registry.test.ts packages/utils/src/llm/model-registry.ts' ]; then
  git diff --binary "$base_sha" "$final_sha" -- packages/common/src/feature-flags/constants.ts packages/utils/src/llm/index.test.ts packages/utils/src/llm/model-registry.test.ts packages/utils/src/llm/model-registry.ts | git apply
else
  git diff --binary "$base_sha" "$final_sha" | git apply
fi

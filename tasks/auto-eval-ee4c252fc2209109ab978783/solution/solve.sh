#!/usr/bin/env bash
set -euo pipefail
setup-autoeval-repo
cd /workspace/factory-mono
base_sha=5c53ab73ccae19684caff538ac2f4a0513f6dffb
final_sha=64751340f185bb698a3c10f4ced8895ecb602587
git fetch --no-tags --depth=1 origin "$final_sha" || git fetch --no-tags origin "$final_sha"
if [ -n 'packages/frontend/src/features/sessions/services/DroidConnectionManager.test.ts packages/frontend/src/services/session/constants.ts' ]; then
  git diff --binary "$base_sha" "$final_sha" -- packages/frontend/src/features/sessions/services/DroidConnectionManager.test.ts packages/frontend/src/services/session/constants.ts | git apply
else
  git diff --binary "$base_sha" "$final_sha" | git apply
fi

#!/usr/bin/env bash
set -euo pipefail
setup-autoeval-repo
cd /workspace/factory-mono
base_sha=f4a87890b16b00067f7e4f9589f8d8529d2f42bf
final_sha=d7137f7358063e1d37aef29f162a43a82950e7f1
git fetch --no-tags --depth=1 origin "$final_sha" || git fetch --no-tags origin "$final_sha"
if [ -n 'apps/backend/src/data/models/organization/creation/handlers.test.ts apps/backend/src/data/models/organization/creation/handlers.ts' ]; then
  git diff --binary "$base_sha" "$final_sha" -- apps/backend/src/data/models/organization/creation/handlers.test.ts apps/backend/src/data/models/organization/creation/handlers.ts | git apply
else
  git diff --binary "$base_sha" "$final_sha" | git apply
fi

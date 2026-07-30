#!/usr/bin/env bash
set -euo pipefail
setup-autoeval-repo
cd /workspace/factory-mono
base_sha=9a89363c99c8a204c34d85a53c85a1186424d4c5
final_sha=bad3df196ee58b736bac2b20ab9c41278c4aa4d4
git fetch --no-tags --depth=1 origin "$final_sha" || git fetch --no-tags origin "$final_sha"
if [ -n 'apps/backend/public/api/v0/openapi.json apps/backend/src/features/llm/model-ids.test.ts apps/backend/src/features/llm/model-ids.ts apps/cli/fixtures/llm-streaming/okappa-alpha.basic.json apps/cli/fixtures/llm-streaming/olive-05-22.basic.json apps/cli/fixtures/llm-streaming/omaffa-alpha.basic.json packages/common/src/feature-flags/constants.ts packages/common/src/settings/schema.ts packages/droid-sdk-ext/src/protocol/droid/schemas/constants.ts packages/droid-sdk-ext/src/protocol/llm/enums.ts packages/droid-sdk-ext/tests/schemas.test.ts packages/utils/src/llm/model-registry.test.ts packages/utils/src/llm/model-registry.ts' ]; then
  git diff --binary "$base_sha" "$final_sha" -- apps/backend/public/api/v0/openapi.json apps/backend/src/features/llm/model-ids.test.ts apps/backend/src/features/llm/model-ids.ts apps/cli/fixtures/llm-streaming/okappa-alpha.basic.json apps/cli/fixtures/llm-streaming/olive-05-22.basic.json apps/cli/fixtures/llm-streaming/omaffa-alpha.basic.json packages/common/src/feature-flags/constants.ts packages/common/src/settings/schema.ts packages/droid-sdk-ext/src/protocol/droid/schemas/constants.ts packages/droid-sdk-ext/src/protocol/llm/enums.ts packages/droid-sdk-ext/tests/schemas.test.ts packages/utils/src/llm/model-registry.test.ts packages/utils/src/llm/model-registry.ts | git apply
else
  git diff --binary "$base_sha" "$final_sha" | git apply
fi

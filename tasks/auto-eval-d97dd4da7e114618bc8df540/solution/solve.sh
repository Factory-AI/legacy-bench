#!/usr/bin/env bash
set -euo pipefail
setup-autoeval-repo
cd /workspace/factory-mono
base_sha=89d6a23931c32cc94a9c0bbfb82c65a0fd821377
final_sha=bb7fbe38d35cb18c1deb678c4a34eb914be9f94f
git fetch --no-tags --depth=1 origin "$final_sha" || git fetch --no-tags origin "$final_sha"
if [ -n 'apps/backend/src/services/automations/ci-yaml-editor.test.ts apps/backend/src/services/automations/ci-yaml-editor.ts apps/backend/src/services/integrations/github/droid-action.test.ts apps/backend/src/services/integrations/github/droid-action.ts packages/frontend/src/features/automations-v2/utils/buildCITemplateYamlParams.test.ts packages/frontend/src/features/automations-v2/utils/buildCITemplateYamlParams.ts' ]; then
  git diff --binary "$base_sha" "$final_sha" -- apps/backend/src/services/automations/ci-yaml-editor.test.ts apps/backend/src/services/automations/ci-yaml-editor.ts apps/backend/src/services/integrations/github/droid-action.test.ts apps/backend/src/services/integrations/github/droid-action.ts packages/frontend/src/features/automations-v2/utils/buildCITemplateYamlParams.test.ts packages/frontend/src/features/automations-v2/utils/buildCITemplateYamlParams.ts | git apply
else
  git diff --binary "$base_sha" "$final_sha" | git apply
fi

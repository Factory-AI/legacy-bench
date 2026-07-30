#!/usr/bin/env bash
set -euo pipefail
setup-autoeval-repo
cd /workspace/factory-mono
base_sha=a01665673ca4b3ebd2863577d75081a87d28e13b
final_sha=86b4007f6b51a02653adcfa6526694c1d44eb46e
git fetch --no-tags --depth=1 origin "$final_sha" || git fetch --no-tags origin "$final_sha"
if [ -n 'apps/backend/src/app/api/v0/automations/handlers.test.ts apps/backend/src/app/api/v0/automations/handlers.ts packages/common/src/api/v0/automations/schemas.ts packages/frontend/src/features/automations-v2/hooks/useCreateAutomationV2.test.ts packages/frontend/src/features/automations-v2/hooks/useCreateAutomationV2.ts packages/frontend/src/features/automations-v2/pages/AutomationsV2.page.test.tsx packages/frontend/src/features/automations-v2/pages/AutomationsV2.page.tsx' ]; then
  git diff --binary "$base_sha" "$final_sha" -- apps/backend/src/app/api/v0/automations/handlers.test.ts apps/backend/src/app/api/v0/automations/handlers.ts packages/common/src/api/v0/automations/schemas.ts packages/frontend/src/features/automations-v2/hooks/useCreateAutomationV2.test.ts packages/frontend/src/features/automations-v2/hooks/useCreateAutomationV2.ts packages/frontend/src/features/automations-v2/pages/AutomationsV2.page.test.tsx packages/frontend/src/features/automations-v2/pages/AutomationsV2.page.tsx | git apply
else
  git diff --binary "$base_sha" "$final_sha" | git apply
fi

#!/usr/bin/env bash
set -euo pipefail
setup-autoeval-repo
cd /workspace/factory-mono
base_sha=54d43037a782354226ac389480ac9a97454cc4ed
final_sha=f4a87890b16b00067f7e4f9589f8d8529d2f42bf
git fetch --no-tags --depth=1 origin "$final_sha" || git fetch --no-tags origin "$final_sha"
if [ -n 'packages/component-library/src/layout/SessionManager/SessionManager.tsx packages/component-library/src/layout/SessionManager/types.ts packages/frontend/src/features/sessions/modules/SessionManager.module.test.tsx packages/frontend/src/features/sessions/modules/SessionManager.module.tsx packages/frontend/src/features/settings/components/OrganizationSection.module.test.tsx packages/frontend/src/features/settings/components/OrganizationSection.module.tsx packages/frontend/src/features/settings/pages/GeneralSettings.page.tsx' ]; then
  git diff --binary "$base_sha" "$final_sha" -- packages/component-library/src/layout/SessionManager/SessionManager.tsx packages/component-library/src/layout/SessionManager/types.ts packages/frontend/src/features/sessions/modules/SessionManager.module.test.tsx packages/frontend/src/features/sessions/modules/SessionManager.module.tsx packages/frontend/src/features/settings/components/OrganizationSection.module.test.tsx packages/frontend/src/features/settings/components/OrganizationSection.module.tsx packages/frontend/src/features/settings/pages/GeneralSettings.page.tsx | git apply
else
  git diff --binary "$base_sha" "$final_sha" | git apply
fi

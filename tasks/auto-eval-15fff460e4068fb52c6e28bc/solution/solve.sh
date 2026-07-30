#!/usr/bin/env bash
set -euo pipefail
setup-autoeval-repo
cd /workspace/factory-mono
base_sha=6cdcf4ff45ee8a709e756699cce2142c2aa97c24
final_sha=8b5538da419484dabbaa950fa7caed2372180d5d
git fetch --no-tags --depth=1 origin "$final_sha" || git fetch --no-tags origin "$final_sha"
if [ -n 'packages/common/src/sessionV2/display/types.ts packages/component-library/src/layout/SessionManager/SessionListV2.test.tsx packages/component-library/src/layout/SessionManager/SessionListV2.tsx packages/component-library/src/layout/SessionManager/SessionListV2.utils.test.ts packages/component-library/src/layout/SessionManager/SessionListV2.utils.ts packages/component-library/src/layout/SessionManager/SessionListV2FilterMenu.stories.tsx packages/component-library/src/layout/SessionManager/SessionListV2FilterMenu.test.tsx packages/component-library/src/layout/SessionManager/SessionListV2FilterMenu.tsx packages/component-library/src/layout/SessionManager/SessionManager.test.tsx packages/component-library/src/layout/SessionManager/constants.ts packages/component-library/src/layout/SessionManager/types.ts packages/frontend/src/features/sessions/hooks/buildSessionsList.test.ts packages/frontend/src/features/sessions/hooks/buildSessionsList.ts' ]; then
  git diff --binary "$base_sha" "$final_sha" -- packages/common/src/sessionV2/display/types.ts packages/component-library/src/layout/SessionManager/SessionListV2.test.tsx packages/component-library/src/layout/SessionManager/SessionListV2.tsx packages/component-library/src/layout/SessionManager/SessionListV2.utils.test.ts packages/component-library/src/layout/SessionManager/SessionListV2.utils.ts packages/component-library/src/layout/SessionManager/SessionListV2FilterMenu.stories.tsx packages/component-library/src/layout/SessionManager/SessionListV2FilterMenu.test.tsx packages/component-library/src/layout/SessionManager/SessionListV2FilterMenu.tsx packages/component-library/src/layout/SessionManager/SessionManager.test.tsx packages/component-library/src/layout/SessionManager/constants.ts packages/component-library/src/layout/SessionManager/types.ts packages/frontend/src/features/sessions/hooks/buildSessionsList.test.ts packages/frontend/src/features/sessions/hooks/buildSessionsList.ts | git apply
else
  git diff --binary "$base_sha" "$final_sha" | git apply
fi

#!/usr/bin/env bash
set -euo pipefail
setup-autoeval-repo
cd /workspace/factory-mono
base_sha=82290edd1903d7b6aa512a9d6b558ee398cdc99b
final_sha=37d767d41040bda53ecd635dc9c9f45326e84076
git fetch --no-tags --depth=1 origin "$final_sha" || git fetch --no-tags origin "$final_sha"
if [ -n 'apps/cli/src/controllers/SessionController.test.ts apps/cli/src/controllers/SessionController.ts apps/cli/src/core/AgentLoop.integration.test.ts apps/cli/src/core/AgentLoop.test.ts apps/cli/src/core/AgentLoop.ts apps/cli/src/exec/streamingJsonRpcExecRunner.test.ts apps/cli/src/exec/streamingJsonRpcExecRunner.ts apps/cli/src/hooks/compaction/CompactionManager.test.ts apps/cli/src/hooks/compaction/CompactionManager.ts apps/cli/src/services/SessionService.ts apps/cli/src/services/daemon/InProcessDaemonRuntime.test.ts apps/cli/src/services/daemon/InProcessDaemonRuntime.ts apps/cli/src/utils/systemInfo.test.ts apps/cli/src/utils/systemInfo.ts packages/daemon-core/src/server/handlers/droid-request-handler.test.ts packages/daemon-core/src/server/handlers/droid-request-handler.ts packages/droid-sdk-ext/src/protocol/droid/schemas/client.ts packages/droid-sdk-ext/src/protocol/droid/schemas/constants.ts packages/droid-sdk-ext/tests/schemas.test.ts' ]; then
  git diff --binary "$base_sha" "$final_sha" -- apps/cli/src/controllers/SessionController.test.ts apps/cli/src/controllers/SessionController.ts apps/cli/src/core/AgentLoop.integration.test.ts apps/cli/src/core/AgentLoop.test.ts apps/cli/src/core/AgentLoop.ts apps/cli/src/exec/streamingJsonRpcExecRunner.test.ts apps/cli/src/exec/streamingJsonRpcExecRunner.ts apps/cli/src/hooks/compaction/CompactionManager.test.ts apps/cli/src/hooks/compaction/CompactionManager.ts apps/cli/src/services/SessionService.ts apps/cli/src/services/daemon/InProcessDaemonRuntime.test.ts apps/cli/src/services/daemon/InProcessDaemonRuntime.ts apps/cli/src/utils/systemInfo.test.ts apps/cli/src/utils/systemInfo.ts packages/daemon-core/src/server/handlers/droid-request-handler.test.ts packages/daemon-core/src/server/handlers/droid-request-handler.ts packages/droid-sdk-ext/src/protocol/droid/schemas/client.ts packages/droid-sdk-ext/src/protocol/droid/schemas/constants.ts packages/droid-sdk-ext/tests/schemas.test.ts | git apply
else
  git diff --binary "$base_sha" "$final_sha" | git apply
fi

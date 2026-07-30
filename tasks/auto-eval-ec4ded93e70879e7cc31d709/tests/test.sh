#!/usr/bin/env bash
set -uo pipefail
mkdir -p /logs/verifier
: > /logs/verifier/test.log
if [ ! -d /workspace/factory-mono/.git ]; then
  echo 'missing /workspace/factory-mono checkout; agent did not initialize the task workspace' >&2; echo 0 > /logs/verifier/reward.txt; exit 0
fi
cd /workspace/factory-mono || { echo 'cannot cd to /workspace/factory-mono' >&2; echo 0 > /logs/verifier/reward.txt; exit 0 ; }
actual_sha=$(git rev-parse HEAD 2>/dev/null || true)
base_sha=82290edd1903d7b6aa512a9d6b558ee398cdc99b
if [ "$actual_sha" = "$base_sha" ]; then
  echo "WARNING: workspace is still exactly at base SHA; agent may not have changed files" | tee -a /logs/verifier/test.log
fi
# Keep dependencies present if the agent initialized the repo but removed node_modules.
if [ ! -d node_modules ]; then
  echo "+ npm install" | tee -a /logs/verifier/test.log
  (npm install) >> /logs/verifier/test.log 2>&1 || { echo "setup command failed: npm install" | tee -a /logs/verifier/test.log; echo 0 > /logs/verifier/reward.txt; exit 0; }
  echo "+ test ! -d packages/eslint-config || npm run setup --workspace=@factory/eslint-config" | tee -a /logs/verifier/test.log
  (test ! -d packages/eslint-config || npm run setup --workspace=@factory/eslint-config) >> /logs/verifier/test.log 2>&1 || { echo "setup command failed: test ! -d packages/eslint-config || npm run setup --workspace=@factory/eslint-config" | tee -a /logs/verifier/test.log; echo 0 > /logs/verifier/reward.txt; exit 0; }
fi
echo "+ cd apps/cli && NODE_ENV=test npx vitest run src/controllers/SessionController.test.ts src/core/AgentLoop.integration.test.ts src/core/AgentLoop.test.ts src/exec/streamingJsonRpcExecRunner.test.ts src/hooks/compaction/CompactionManager.test.ts src/services/daemon/InProcessDaemonRuntime.test.ts src/utils/systemInfo.test.ts --coverage.enabled=false && cd ../../packages/daemon-core && npx vitest run src/server/handlers/droid-request-handler.test.ts --coverage.enabled=false && cd ../droid-sdk-ext && npx vitest run tests/schemas.test.ts --coverage.enabled=false" | tee -a /logs/verifier/test.log
bash -lc 'cd apps/cli && NODE_ENV=test npx vitest run src/controllers/SessionController.test.ts src/core/AgentLoop.integration.test.ts src/core/AgentLoop.test.ts src/exec/streamingJsonRpcExecRunner.test.ts src/hooks/compaction/CompactionManager.test.ts src/services/daemon/InProcessDaemonRuntime.test.ts src/utils/systemInfo.test.ts --coverage.enabled=false && cd ../../packages/daemon-core && npx vitest run src/server/handlers/droid-request-handler.test.ts --coverage.enabled=false && cd ../droid-sdk-ext && npx vitest run tests/schemas.test.ts --coverage.enabled=false' >> /logs/verifier/test.log 2>&1
status=$?
if [ "$status" -eq 0 ]; then
  echo 1 > /logs/verifier/reward.txt
else
  echo "validator failed with exit code $status" | tee -a /logs/verifier/test.log
  echo 0 > /logs/verifier/reward.txt
fi
exit 0

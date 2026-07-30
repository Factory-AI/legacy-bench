#!/usr/bin/env bash
set -uo pipefail
mkdir -p /logs/verifier
: > /logs/verifier/test.log
if [ ! -d /workspace/factory-mono/.git ]; then
  echo 'missing /workspace/factory-mono checkout; agent did not initialize the task workspace' >&2; echo 0 > /logs/verifier/reward.txt; exit 0
fi
cd /workspace/factory-mono || { echo 'cannot cd to /workspace/factory-mono' >&2; echo 0 > /logs/verifier/reward.txt; exit 0 ; }
actual_sha=$(git rev-parse HEAD 2>/dev/null || true)
base_sha=a01665673ca4b3ebd2863577d75081a87d28e13b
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
echo "+ cd apps/signal && FACTORY_ENV=dev npm test -- droid-analysis.test.ts run-triage-automation.test.ts && FACTORY_ENV=dev npm run typecheck && FACTORY_ENV=dev npm run lint" | tee -a /logs/verifier/test.log
bash -lc 'cd apps/signal && FACTORY_ENV=dev npm test -- droid-analysis.test.ts run-triage-automation.test.ts && FACTORY_ENV=dev npm run typecheck && FACTORY_ENV=dev npm run lint' >> /logs/verifier/test.log 2>&1
status=$?
if [ "$status" -eq 0 ]; then
  echo 1 > /logs/verifier/reward.txt
else
  echo "validator failed with exit code $status" | tee -a /logs/verifier/test.log
  echo 0 > /logs/verifier/reward.txt
fi
exit 0

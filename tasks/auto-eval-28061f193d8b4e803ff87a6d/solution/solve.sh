#!/usr/bin/env bash
set -euo pipefail
setup-autoeval-repo
cd /workspace/factory-mono
base_sha=a01665673ca4b3ebd2863577d75081a87d28e13b
final_sha=2b268209241435f6e89e560bd907454af0bf4c07
git fetch --no-tags --depth=1 origin "$final_sha" || git fetch --no-tags origin "$final_sha"
if [ -n 'apps/signal/src/droid-analysis.test.ts apps/signal/src/droid-analysis.ts' ]; then
  git diff --binary "$base_sha" "$final_sha" -- apps/signal/src/droid-analysis.test.ts apps/signal/src/droid-analysis.ts | git apply
else
  git diff --binary "$base_sha" "$final_sha" | git apply
fi

#!/usr/bin/env bash
set -euo pipefail
setup-autoeval-repo
cd /workspace/factory-mono
base_sha=cba7d137f23d04d940148b44bb5f46807ec8b84a
final_sha=6adfc0e267f1c1b3d5164d6c592b35914aaee6a3
git fetch --no-tags --depth=1 origin "$final_sha" || git fetch --no-tags origin "$final_sha"
if [ -n 'apps/cli/src/utils/certificates/countSystemCertificatesForPlatform.ts apps/cli/src/utils/certificates/getCertificateThumbprint.test.ts apps/cli/src/utils/certificates/getCertificateThumbprint.ts apps/cli/src/utils/constants.ts apps/cli/src/utils/systemCertificates.test.ts apps/cli/src/utils/systemCertificates.ts' ]; then
  git diff --binary "$base_sha" "$final_sha" -- apps/cli/src/utils/certificates/countSystemCertificatesForPlatform.ts apps/cli/src/utils/certificates/getCertificateThumbprint.test.ts apps/cli/src/utils/certificates/getCertificateThumbprint.ts apps/cli/src/utils/constants.ts apps/cli/src/utils/systemCertificates.test.ts apps/cli/src/utils/systemCertificates.ts | git apply
else
  git diff --binary "$base_sha" "$final_sha" | git apply
fi

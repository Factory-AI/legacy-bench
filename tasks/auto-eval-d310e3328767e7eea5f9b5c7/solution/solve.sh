#!/usr/bin/env bash
set -euo pipefail
setup-autoeval-repo
cd /workspace/factory-mono
base_sha=23779b0f417bef480e9c20040bd900ec0158f8ee
final_sha=54d43037a782354226ac389480ac9a97454cc4ed
git fetch --no-tags --depth=1 origin "$final_sha" || git fetch --no-tags origin "$final_sha"
if [ -n 'apps/backend/src/app/api/organization/members/bulk-invite/route.test.ts apps/backend/src/app/api/organization/members/bulk-invite/route.ts apps/backend/src/app/api/organization/members/bulk-invite/service.test.ts apps/backend/src/app/api/organization/members/bulk-invite/service.ts apps/backend/src/app/api/organization/members/check-emails/route.test.ts apps/backend/src/app/api/organization/members/check-emails/route.ts apps/backend/src/app/api/organization/members/invite/route.ts apps/backend/src/app/api/v0/organization/users/handlers.ts apps/backend/src/app/api/v0/organization/users/invite/route.ts apps/backend/src/clients/workos/index.ts apps/backend/src/data/models/organization/creation/handlers.test.ts apps/backend/src/data/models/organization/creation/handlers.ts apps/backend/src/lib/workos/invitations.ts' ]; then
  git diff --binary "$base_sha" "$final_sha" -- apps/backend/src/app/api/organization/members/bulk-invite/route.test.ts apps/backend/src/app/api/organization/members/bulk-invite/route.ts apps/backend/src/app/api/organization/members/bulk-invite/service.test.ts apps/backend/src/app/api/organization/members/bulk-invite/service.ts apps/backend/src/app/api/organization/members/check-emails/route.test.ts apps/backend/src/app/api/organization/members/check-emails/route.ts apps/backend/src/app/api/organization/members/invite/route.ts apps/backend/src/app/api/v0/organization/users/handlers.ts apps/backend/src/app/api/v0/organization/users/invite/route.ts apps/backend/src/clients/workos/index.ts apps/backend/src/data/models/organization/creation/handlers.test.ts apps/backend/src/data/models/organization/creation/handlers.ts apps/backend/src/lib/workos/invitations.ts | git apply
else
  git diff --binary "$base_sha" "$final_sha" | git apply
fi

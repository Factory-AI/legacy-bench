# auto-eval-d5c48ad183d6a0c7eb589c30

You are solving an AutoEval-derived Factory engineering task.

## Workspace setup (required first step)

The repository is intentionally not baked into the image because it is private. Before editing code, run:

```bash
setup-autoeval-repo
cd /workspace/factory-mono
```

`setup-autoeval-repo` clones `https://github.com/Factory-AI/factory-mono.git` using `GH_TOKEN` when available, checks out base SHA `f4a87890b16b00067f7e4f9589f8d8529d2f42bf`, and runs the task setup commands. Work only inside `/workspace/factory-mono`.

Do not read or depend on `/tests` or `/solution`; those are evaluator-only Harbor paths.

## Visible context

The repository is checked out at the base commit. Implement the user request and run the visible local validator before finishing.

## User task

[user]
Reconstruct the original task from PR provenance.
PR intent: ## Description
PR description: ## Description Shortens generated sub-organization IDs. Sub-org Firestore document IDs were previously full UUIDs (`randomUUID()`); they are now compact 20-character base-36 strings (alphabet `0123456789abcdefghijklmnopqrstuvwxyz`). Key changes in `apps/backend/src/data/models/organization/creation/handlers.ts`: - Added `generateSubOrganizationId()` which builds a 20-char ID using `randomInt()` over the base-36 alphabet. - Added `createSubOrganizationFirestoreDocument()` which writes the new or…
Linked issue(s): https://linear.app/factoryai/issue/QOL-4
Diff summary: diff --git a/apps/backend/src/data/models/organization/creation/handlers.test.ts b/apps/backend/src/data/models/organization/creation/handlers.test.ts index d72ad3e51f8..cda427c9edb 100644 --- a/apps/backend/src/data/models/organization/creation/handlers.test.ts +++ b/apps/backend/src/data/models/organization/creation/handlers.test.ts @@ -16,7 +16,7 @@ import type { Mock } from 'vitest'; vi.mock('node:crypto', async () => ({ ...(await vi.importActual<typeof import('node:crypto')>('node:crypto')), - randomUUID: vi.fn(() => 'new-sub-org'), + randomInt: vi.fn(() => 0), })); vi.mock('firebase-admin/firestore', async () => ({ @@ -108,7 +108,7 @@ vi.mock('@/services/orb/subscriptions', async () =…

# auto-eval-9f8e7348f1a203202915a9d7

You are solving an AutoEval-derived Factory engineering task.

## Workspace setup (required first step)

The repository is intentionally not baked into the image because it is private. Before editing code, run:

```bash
setup-autoeval-repo
cd /workspace/factory-mono
```

`setup-autoeval-repo` clones `https://github.com/Factory-AI/factory-mono.git` using `GH_TOKEN` when available, checks out base SHA `bdfb867d3c43c9774b2b16b9659c5b3a866450aa`, and runs the task setup commands. Work only inside `/workspace/factory-mono`.

Do not read or depend on `/tests` or `/solution`; those are evaluator-only Harbor paths.

## Visible context

The repository is checked out at the base commit. Implement the user request and run the visible local validator before finishing.

## User task

[user]
Reconstruct the original task from PR provenance.
PR intent: ## Description
PR description: ## Description Removes every remaining path where **Local** can surface (or crash) in the web app. Local connects only over the desktop app's IPC bridge, so the browser can never reach a local daemon. This consolidates the abandoned PR #14187 (`make Local machine desktop-only, remove web code path`) plus a broader audit of `getDaemonConnection(LOCAL_MACHINE_ID)` call sites that were still reachable on web. - **Provider**: `DroidConnectionProvider` no longer initializes a local connection on web…
Linked issue(s): https://linear.app/factoryai/issue/APP-607
Diff summary: diff --git a/apps/web/e2e-compat/new-web-old-daemon.spec.ts b/apps/web/e2e-compat/new-web-old-daemon.spec.ts index 51205fd708f..9aac86ede97 100644 --- a/apps/web/e2e-compat/new-web-old-daemon.spec.ts +++ b/apps/web/e2e-compat/new-web-old-daemon.spec.ts @@ -4,6 +4,7 @@ import path from 'path'; import { expect } from '@playwright/test'; import { mockMe } from '../e2e/test-utils/auth'; +import { mockDesktopApp } from '../e2e/test-utils/mockDesktopApp'; import { test } from '../e2e/test-utils/test'; const TEST_RUN_ID = Math.random().toString(36).substring(2, 10); @@ -55,6 +56,11 @@ test.describe('New Web → Old Daemon', () => { fs.mkdirSync(E2E_WORKSPACE_DIR, { recursive: true }); fs.writeFileSy…

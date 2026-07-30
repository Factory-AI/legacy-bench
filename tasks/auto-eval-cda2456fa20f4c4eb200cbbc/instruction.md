# auto-eval-cda2456fa20f4c4eb200cbbc

You are solving an AutoEval-derived Factory engineering task.

## Workspace setup (required first step)

The repository is intentionally not baked into the image because it is private. Before editing code, run:

```bash
setup-autoeval-repo
cd /workspace/factory-mono
```

`setup-autoeval-repo` clones `https://github.com/Factory-AI/factory-mono.git` using `GH_TOKEN` when available, checks out base SHA `bb7fbe38d35cb18c1deb678c4a34eb914be9f94f`, and runs the task setup commands. Work only inside `/workspace/factory-mono`.

Do not read or depend on `/tests` or `/solution`; those are evaluator-only Harbor paths.

## Visible context

The repository is checked out at the base commit. Implement the user request and run the visible local validator before finishing.

## User task

[user]
Reconstruct the original task from PR provenance.
PR intent: ## What
PR description: ## What Two related steps of the CLI-832 schema-collapse, combined: 1. **C3 — SDK-local remainder:** formalize the genuinely SDK-local schema symbols and break the last `protocol/ -> schemas/` reverse coupling. 2. **MCP OAuth source of truth:** make `@factory/droid-sdk-ext` the single authored home for the MCP OAuth enum + schema, hard-cutting the definitions out of `@factory/common`. Stacked on the merged C2+ work (#14955, #14965). Base: `dev`. --- ## Part 1 — C3: SDK-local remainder - **mcp-o…
Linked issue(s): https://linear.app/factoryai/issue/CLI-832
Diff summary: diff --git a/apps/cli/src/exec/streamingJsonRpcExecRunner.ts b/apps/cli/src/exec/streamingJsonRpcExecRunner.ts index 55bc4d99c8c..1007e9c3cf7 100644 --- a/apps/cli/src/exec/streamingJsonRpcExecRunner.ts +++ b/apps/cli/src/exec/streamingJsonRpcExecRunner.ts @@ -10,7 +10,6 @@ import * as fs from 'fs/promises'; import * as path from 'path'; import * as readline from 'readline'; -import { McpOAuthTokenEndpointAuthMethod } from '@factory/common/mcp-oauth'; import { SESSION_TAG_BTW_FORK, SESSION_TAG_SUBAGENT, @@ -64,6 +63,7 @@ import { type WarmupCacheRequest, type SandboxStatus, } from '@factory/droid-sdk-ext/protocol/droid'; +import { McpOAuthTokenEndpointAuthMethod } from '@factory/droid-sdk-e…

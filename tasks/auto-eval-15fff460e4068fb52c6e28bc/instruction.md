# auto-eval-15fff460e4068fb52c6e28bc

You are solving an AutoEval-derived Factory engineering task.

## Workspace setup (required first step)

The repository is intentionally not baked into the image because it is private. Before editing code, run:

```bash
setup-autoeval-repo
cd /workspace/factory-mono
```

`setup-autoeval-repo` clones `https://github.com/Factory-AI/factory-mono.git` using `GH_TOKEN` when available, checks out base SHA `6cdcf4ff45ee8a709e756699cce2142c2aa97c24`, and runs the task setup commands. Work only inside `/workspace/factory-mono`.

Do not read or depend on `/tests` or `/solution`; those are evaluator-only Harbor paths.

## Visible context

The repository is checked out at the base commit. Implement the user request and run the visible local validator before finishing.

## User task

[user]
Reconstruct the original task from PR provenance.
PR intent: ## Description
PR description: ## Description - Adds automation classification to session display data from the structured automation session tag. - Adds an `Automations` option to the SidebarV2 Type filter, defaulted on. - Preserves existing cwd/project grouping and handles older persisted sidebar settings by merging defaults. ## Related Issue Closes APP-804 ## Potential Risk & Impact Low. This changes SidebarV2 filtering state and persisted settings, with backward compatibility for existing localStorage values that do not…
Linked issue(s): https://linear.app/factoryai/issue/APP-804
Diff summary: diff --git a/packages/common/src/sessionV2/display/types.ts b/packages/common/src/sessionV2/display/types.ts index 8998ab58d07..88f0756e3bf 100644 --- a/packages/common/src/sessionV2/display/types.ts +++ b/packages/common/src/sessionV2/display/types.ts @@ -33,6 +33,8 @@ export interface SessionDisplayInfo { isLegacy?: boolean; // From backend - indicates legacy sessions to be archived messagesCount?: number; // Number of messages in the session tags?: SessionTag[]; + /** Derived from the structured automation session tag for sidebar filtering. */ + isAutomation?: boolean; isPinned?: boolean; // Whether the session is pinned to the top archivedAt?: string; // ISO timestamp - presence indicat…

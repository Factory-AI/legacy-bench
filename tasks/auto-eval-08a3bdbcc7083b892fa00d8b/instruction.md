# auto-eval-08a3bdbcc7083b892fa00d8b

You are solving an AutoEval-derived Factory engineering task.

## Workspace setup (required first step)

The repository is intentionally not baked into the image because it is private. Before editing code, run:

```bash
setup-autoeval-repo
cd /workspace/factory-mono
```

`setup-autoeval-repo` clones `https://github.com/Factory-AI/factory-mono.git` using `GH_TOKEN` when available, checks out base SHA `a01665673ca4b3ebd2863577d75081a87d28e13b`, and runs the task setup commands. Work only inside `/workspace/factory-mono`.

Do not read or depend on `/tests` or `/solution`; those are evaluator-only Harbor paths.

## Visible context

The repository is checked out at the base commit. Implement the user request and run the visible local validator before finishing.

## User task

[user]
Reconstruct the original task from PR provenance.
PR intent: ## Description
PR description: ## Description For **local** automations the pending-creation screen stays visible until the setup session actually finishes: the local daemon's `listAutomations()` only returns an entry with a `path` once the setup agent writes the file as its final step. For **remote** automations the screen was dismissed early, so a stuck or blocked setup session gave no visual cue and the user was redirected to the automation prematurely. Two create-time signals caused the early dismissal: - The backend pre…
Linked issue(s): https://linear.app/factoryai/issue/AUT-741
Diff summary: diff --git a/apps/backend/src/app/api/v0/automations/handlers.test.ts b/apps/backend/src/app/api/v0/automations/handlers.test.ts index c6286c00eff..5f5f74ac84f 100644 --- a/apps/backend/src/app/api/v0/automations/handlers.test.ts +++ b/apps/backend/src/app/api/v0/automations/handlers.test.ts @@ -201,6 +201,59 @@ describe('createAutomationHandler', () => { }); }); + it('pushes a create-time computer scaffold by default (no setup session)', async () => { + const automation = makeFirestoreAutomation({ computerId: 'comp-1' }); + mockCreateAutomation.mockResolvedValue(automation); + + const body: CreateAutomationRequest = { + name: 'Daily Tests', + prompt: 'Run tests', + schedule: '0 9 * * *', +…

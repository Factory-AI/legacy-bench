# auto-eval-ec4ded93e70879e7cc31d709

You are solving an AutoEval-derived Factory engineering task.

## Workspace setup (required first step)

The repository is intentionally not baked into the image because it is private. Before editing code, run:

```bash
setup-autoeval-repo
cd /workspace/factory-mono
```

`setup-autoeval-repo` clones `https://github.com/Factory-AI/factory-mono.git` using `GH_TOKEN` when available, checks out base SHA `82290edd1903d7b6aa512a9d6b558ee398cdc99b`, and runs the task setup commands. Work only inside `/workspace/factory-mono`.

Do not read or depend on `/tests` or `/solution`; those are evaluator-only Harbor paths.

## Visible context

The repository is checked out at the base commit. Implement the user request and run the visible local validator before finishing.

## User task

[user]
Reconstruct the original task from PR provenance.
PR intent: ## Description
PR description: ## Description Makes the "how to enter a mission" hint in the system reminder surface-aware. A `sessionOriginHint` is now plumbed through the `LoadSession` flow (client schema → daemon handler → worker `SessionController.loadSession` → `SessionService`) so the worker knows which client surface a session belongs to. `formatSystemReminder` then renders the appropriate guidance: - **TUI** (`cli_tui`): "run the `/missions` slash command" - **Desktop / Web**: "open Mission Control, or select Mission…
Linked issue(s): No linked issue URL
Diff summary: diff --git a/apps/cli/src/controllers/SessionController.test.ts b/apps/cli/src/controllers/SessionController.test.ts index f57bc8dc44f..2526e6929fe 100644 --- a/apps/cli/src/controllers/SessionController.test.ts +++ b/apps/cli/src/controllers/SessionController.test.ts @@ -466,6 +466,29 @@ describe('SessionController', () => { mockLoadHistory.mockRestore(); }); + it('should store the provided sessionOriginHint as the current session origin', async () => { + const sessionService = getSessionService(); + const mockLoadSession = vi + .spyOn(sessionService, 'loadSession') + .mockResolvedValue({ + id: 'test-session-id', + title: 'Existing session title', + cwd: '/test/path', + messages: [], + } a…

# auto-eval-28061f193d8b4e803ff87a6d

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
PR description: ## Description Fixes Signal triage automation runs that complete useful dedup analysis but return a non-zero `droid exec` status. The runner now treats completed triage output with parsed audit rows, parsed decisions, or an `Analysis complete` / `Outcome:` summary as a successful run, so the automation can finish and sync ticket status instead of failing after a valid dedup pass. Also tightens the triage prompt so duplicate skips show the candidate ticket that was identified/drafted and the exa…
Linked issue(s): https://linear.app/factoryai/issue/CL-739/triage-running-on-droid-computer
Diff summary: diff --git a/apps/signal/src/droid-analysis.test.ts b/apps/signal/src/droid-analysis.test.ts index f6b2127e0be..e8448f09101 100644 --- a/apps/signal/src/droid-analysis.test.ts +++ b/apps/signal/src/droid-analysis.test.ts @@ -380,6 +380,45 @@ describe('runDroidAnalysis', () => { expect(result.auditEventsParsed).toBe(2); }); + it('treats non-zero droid exit with completed dedup output as success', async () => { + setupSpawn({ + stdout: JSON.stringify({ + type: 'result', + subtype: 'failure', + result: + 'Analysis complete.\n\n' + + '**Outcome: 0 tickets created.** Duplicate Drafts:\n' + + '- Drafted `[Signal Friction] BYOK provider errors` for CLI, duplicate of CLI-123.\n', + }), + stderr: ''…

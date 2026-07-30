# auto-eval-d97dd4da7e114618bc8df540

You are solving an AutoEval-derived Factory engineering task.

## Workspace setup (required first step)

The repository is intentionally not baked into the image because it is private. Before editing code, run:

```bash
setup-autoeval-repo
cd /workspace/factory-mono
```

`setup-autoeval-repo` clones `https://github.com/Factory-AI/factory-mono.git` using `GH_TOKEN` when available, checks out base SHA `89d6a23931c32cc94a9c0bbfb82c65a0fd821377`, and runs the task setup commands. Work only inside `/workspace/factory-mono`.

Do not read or depend on `/tests` or `/solution`; those are evaluator-only Harbor paths.

## Visible context

The repository is checked out at the base commit. Implement the user request and run the visible local validator before finishing.

## User task

[user]
Reconstruct the original task from PR provenance.
PR intent: ## Description
PR description: ## Description The Software Factory "Code Review" automation templates generated a `droid-review.yml` whose `Factory-AI/droid-action` step passed inputs the action does not accept: - **Wrong input names** — emitted `depth` / `model` / `reasoning`, but the action reads `review_depth` / `review_model` / `reasoning_effort`, so all three were silently ignored. - **Dropped "Shallow" depth** — only `depth: deep` was ever written, so a user picking "Shallow" still got a deep review. - **Dead `prompt:`…
Linked issue(s): No linked issue URL
Diff summary: diff --git a/apps/backend/src/services/automations/ci-yaml-editor.test.ts b/apps/backend/src/services/automations/ci-yaml-editor.test.ts index ddcab46572a..0f70c9edc0c 100644 --- a/apps/backend/src/services/automations/ci-yaml-editor.test.ts +++ b/apps/backend/src/services/automations/ci-yaml-editor.test.ts @@ -134,6 +134,46 @@ describe('ci-yaml-editor', () => { expect(result.appliedSummary).toContain('Disabled code-review job'); }); + it('emits review_depth/review_model/reasoning_effort for code-review edits', () => { + const result = applyEditChanges({ + yamlContent: WORKFLOW, + changes: { + mode: { + modeId: 'code-review', + model: 'gpt-5.4', + reasoning: 'high', + depth: 'shallow', + },…

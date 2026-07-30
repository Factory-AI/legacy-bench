# auto-eval-ba9efb8e38e7b246ebbddc80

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
PR description: ## Description Fireworks is decommissioning the Kimi K2.5 serverless endpoint on **2026-06-26** (successor Kimi K2.6), per the "Model Deprecations" notice in #fireworks-factory. Factory routes `ModelID.KIMI_K2_5` to the Fireworks serverless endpoint (`accounts/fireworks/models/kimi-k2p5`, Fireworks listed first in `apiProviders`), so it is impacted. This is the soft-deprecation step, mirroring the GLM-5 / GLM-4.7 precedent: - Mark `KIMI_K2_5` as `deprecated: true` in the model registry (adds th…
Linked issue(s): No linked issue URL
Diff summary: diff --git a/packages/common/src/feature-flags/constants.ts b/packages/common/src/feature-flags/constants.ts index d0eadca249d..b63ee63e1da 100644 --- a/packages/common/src/feature-flags/constants.ts +++ b/packages/common/src/feature-flags/constants.ts @@ -148,6 +148,11 @@ export const FactoryFeatureFlags: Record<string, FactoryFeatureFlag> = { statsigName: 'deprecate_glm_5', defaultValue: false, }, + DeprecateKimiK25: { + displayName: 'Deprecate Droid Core (Kimi K2.5)', + statsigName: 'deprecate_kimi_k2_5', + defaultValue: false, + }, DeprecateGpt5Codex: { displayName: 'Deprecate GPT-5-Codex', statsigName: 'deprecate_gpt_5_codex', diff --git a/packages/utils/src/llm/index.test.ts b/package…

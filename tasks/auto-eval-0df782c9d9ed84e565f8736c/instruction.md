# auto-eval-0df782c9d9ed84e565f8736c

You are solving an AutoEval-derived Factory engineering task.

## Workspace setup (required first step)

The repository is intentionally not baked into the image because it is private. Before editing code, run:

```bash
setup-autoeval-repo
cd /workspace/factory-mono
```

`setup-autoeval-repo` clones `https://github.com/Factory-AI/factory-mono.git` using `GH_TOKEN` when available, checks out base SHA `9a89363c99c8a204c34d85a53c85a1186424d4c5`, and runs the task setup commands. Work only inside `/workspace/factory-mono`.

Do not read or depend on `/tests` or `/solution`; those are evaluator-only Harbor paths.

## Visible context

The repository is checked out at the base commit. Implement the user request and run the visible local validator before finishing.

## User task

[user]
Reconstruct the original task from PR provenance.
PR intent: ## Description
PR description: ## Description Registers the current OpenAI alpha model wiring and removes inactive OpenAI EAP entries: - Repurposes `oxbow-06-01` for Kindle Alpha via `kindle-alpha-api`. - Repurposes `oxide-06-01` for Nova Alpha via `nova-alpha`. - Adds `owl-06-21` for Opal Alpha via `opal-alpha`. - Removes inactive OpenAI EAP registrations, flags, backend mappings, tests, and obsolete CLI fixtures for Olive/Oriel/Ocelot/Okappa/Omaffa. - Bumps the protocol version to `1.89.0` and updates the OpenAPI model enu…
Linked issue(s): No linked issue URL
Diff summary: diff --git a/apps/backend/public/api/v0/openapi.json b/apps/backend/public/api/v0/openapi.json index a69c65e56ee..81c32775edc 100644 --- a/apps/backend/public/api/v0/openapi.json +++ b/apps/backend/public/api/v0/openapi.json @@ -3786,13 +3786,9 @@ "gpt-5.5-pro", "olm-03-05", "orbit-04-09", - "olive-05-22", - "oriel-06-01", "oxide-06-01", "oxbow-06-01", - "ocelot-06-01", - "okappa-alpha", - "omaffa-alpha", + "owl-06-21", "gemini-2.5-flash", "gemini-2.5-pro", "gemini-3-pro-preview", @@ -3813,7 +3809,12 @@ "glm-5", "glm-5.1", "glm-5.2", - "nemotron-3-ultra" + "nemotron-3-ultra", + "olive-05-22", + "oriel-06-01", + "ocelot-06-01", + "okappa-alpha", + "omaffa-alpha" ] }, { "type": "string", "pat…

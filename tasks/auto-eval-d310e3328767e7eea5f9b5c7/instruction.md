# auto-eval-d310e3328767e7eea5f9b5c7

You are solving an AutoEval-derived Factory engineering task.

## Workspace setup (required first step)

The repository is intentionally not baked into the image because it is private. Before editing code, run:

```bash
setup-autoeval-repo
cd /workspace/factory-mono
```

`setup-autoeval-repo` clones `https://github.com/Factory-AI/factory-mono.git` using `GH_TOKEN` when available, checks out base SHA `23779b0f417bef480e9c20040bd900ec0158f8ee`, and runs the task setup commands. Work only inside `/workspace/factory-mono`.

Do not read or depend on `/tests` or `/solution`; those are evaluator-only Harbor paths.

## Visible context

The repository is checked out at the base commit. Implement the user request and run the visible local validator before finishing.

## User task

[user]
Reconstruct the original task from PR provenance.
PR intent: ## Description
PR description: ## Description Quality-of-life improvements (part 2) for sub-organization membership management in the backend, covering two behaviors: - **Allow invites from outside the sub org (PLT-409):** Sub-organization adds no longer require the user to already be a member of the root WorkOS org. New emails are now sent a WorkOS invite scoped directly to the sub-organization role, while existing root members continue to receive a scoped sub-org role. - **Role maximum (PLT-424):** Enforces a maximum of 10…
Linked issue(s): https://linear.app/factoryai/issue/QOL-2
Diff summary: diff --git a/apps/backend/src/app/api/organization/members/bulk-invite/route.test.ts b/apps/backend/src/app/api/organization/members/bulk-invite/route.test.ts index 098ef563b61..9e017fe4ec1 100644 --- a/apps/backend/src/app/api/organization/members/bulk-invite/route.test.ts +++ b/apps/backend/src/app/api/organization/members/bulk-invite/route.test.ts @@ -42,6 +42,13 @@ vi.mock('@/lib/workos/invitations', async () => ({ sendWorkosInvite: vi.fn(), })); +vi.mock('@/lib/workos/memberships', async () => ({ + ...(await vi.importActual<typeof import('@/lib/workos/memberships')>( + '@/lib/workos/memberships' + )), + getWorkOsOrganizationMembership: vi.fn(), +})); + vi.mock('@/clients/workos/index',…
